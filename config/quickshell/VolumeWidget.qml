import QtQuick
import QtQuick.Layouts
import QtQuick.Controls
import Quickshell
import Quickshell.Hyprland
import Quickshell.Services.Pipewire


RowLayout {
	id: volumeRoot
	
	readonly property bool isPanelOpen: Theme.activePopup === "volume"
	readonly property bool keepOpen: Theme.barHovered || popupHover.hovered
onKeepOpenChanged: {
    if (keepOpen) {
        closeTimer.stop();
    } else if (isPanelOpen) {
        closeTimer.restart();
    }
}
	spacing: 0
	
	readonly property PwNode defaultSink: Pipewire.defaultAudioSink
	PwObjectTracker {
		objects: [volumeRoot.defaultSink]
	}

	readonly property real volume: defaultSink?.audio?.volume ?? 0.0
	readonly property bool muted: defaultSink?.audio?.muted ?? false

Timer {
        id: closeTimer
        interval: 220
        repeat: false
        onTriggered: {
        if (!volumeRoot.keepOpen && volumeRoot.isPanelOpen) {
            Theme.closePopups();
  }
 }
}

HyprlandFocusGrab {
    windows: buttonRect.QsWindow.window
        ? [audioPopup, buttonRect.QsWindow.window]
        : [audioPopup]
    active: volumeRoot.isPanelOpen
    onCleared: Theme.closePopups()
}
Rectangle {
	id: buttonRect
	Layout.preferredWidth: Theme.buttonWidth
	Layout.preferredHeight: Theme.buttonHeight
	radius: Theme.buttonRadius
	color: (volumeRoot.isPanelOpen || btnHover.hovered)
            ? Theme.surface_variant
	    : "transparent"
	Behavior on color {
		ColorAnimation {duration: 150 }
}

HoverHandler {
        id: btnHover 
}

Text {
	anchors.centerIn: parent
	text: volumeRoot.muted ? "󰝟" : (volumeRoot.volume > 0.5 ? "󰕾" : "󰖀")
	color: volumeRoot.muted ? Theme.error : Theme.primary
	opacity: volumeRoot.muted ? 0.7 : 1.0
	font.family: Theme.iconFont
	font.pixelSize: Theme.fontSizeIcon
	Behavior on color {
		ColorAnimation { duration: 150 }
 }
}

MouseArea {
	anchors.fill: parent
	cursorShape: Qt.PointingHandCursor
	acceptedButtons: Qt.LeftButton | Qt.RightButton
	onClicked: mouse => {
                if (mouse.button === Qt.LeftButton) {
                    Theme.togglePopup("volume");
                    closeTimer.stop();
                } else if (mouse.button === Qt.RightButton && volumeRoot.defaultSink?.audio) {
                    volumeRoot.defaultSink.audio.muted = !volumeRoot.defaultSink.audio.muted;
                }
            }
            onWheel: event => {
                if (!volumeRoot.defaultSink?.audio) return;
                let step = event.angleDelta.y > 0 ? 0.05 : -0.05;
                volumeRoot.defaultSink.audio.volume = Math.max(0.0, Math.min(1.0, volumeRoot.defaultSink.audio.volume + step));
  }
 }
}
PopupWindow {
	id: audioPopup
	visible: volumeRoot.isPanelOpen
	anchor.item: buttonRect
	anchor.edges: Edges.Bottom | Edges.Right
	anchor.gravity: Edges.Bottom | Edges.Left
	anchor.margins.top: 8
	color: "transparent"

	implicitWidth: 320
	implicitHeight: popupContent.implicitHeight + 24

Rectangle {
	id: popupBg
	anchors.fill: parent
	radius: Theme.popupRadius
	color: Theme.surface_container_highest
	border.color: Theme.outline
	border.width: 1
HoverHandler {
    id: popupHover
}

ColumnLayout {
	id: popupContent
	anchors.left: parent.left
	anchors.right: parent.right
	anchors.top: parent.top
	anchors.margins: 12
	spacing: 12

RowLayout {
	Layout.fillWidth: true

Text {
	text: "Audio Devices"
	color: Theme.on_surface
	font.family: Theme.font
	font.pixelSize: Theme.fontSizeMd + 1
	font.bold: true
	Layout.fillWidth: true
}

MouseArea {
	anchors.fill: parent
	cursorShape: Qt.PointingHandCursor
	onClicked: volumeRoot.isPanelOpen = false
  }
 }


Text {
	text: "Outputs"
	color: Theme.primary
	font.family: Theme.font
	font.pixelSize: Theme.fontSizeSm
	font.bold: true
}

Repeater {
	model: Pipewire.nodes
	delegate: Item {
		required property PwNode modelData
		readonly property bool isSink: modelData.isSink && !modelData.isStream && modelData.audio !== null
		visible: isSink
		Layout.fillWidth: true
		implicitHeight: isSink ? deviceCol.implicitHeight : 0

PwObjectTracker {
	objects: isSink ? [modelData] : []
}

ColumnLayout {
	id: deviceCol
	anchors.left: parent.left
	anchors.right: parent.right
	spacing: 4

RowLayout {
	Layout.fillWidth: true
	spacing: 6

Text {
	text: (Pipewire.defaultAudioSink === modelData ? "● " : "○ ") + (modelData.description || modelData.name)
	color: Pipewire.defaultAudioSink === modelData ? Theme.primary : Theme.on_surface
	font.family: Theme.font
	font.pixelSize: Theme.fontSizeMd - 1
	elide: Text.ElideRight
	Layout.fillWidth: true

MouseArea {
	anchors.fill: parent
	cursorShape: Qt.PointingHandCursor
	onClicked: Pipewire.preferredDefaultAudioSink = modelData
 }
} 

Text {
	text: Math.round((modelData.audio?.volume ?? 0) * 100) + "%"
	color: Theme.on_surface_variant
	font.family: Theme.font
	font.pixelSize: Theme.fontSizeSm
	horizontalAlignment: Text.AlignRight
}
Text {
	text: modelData.audio?.muted ? "󰝟" : "󰕾"
	color: modelData.audio?.muted ? Theme.error : Theme.on_surface_variant
	font.family: Theme.iconFont
	font.pixelSize: 15

MouseArea {
	anchors.fill: parent
	cursorShape: Qt.PointingHandCursor
	onClicked: if (modelData.audio) modelData.audio.muted = !modelData.audio.muted
   
  }
 }
}

Slider { 
	id: volSlider
	Layout.fillWidth: true
	implicitHeight: 18
	from: 0.0
	to: 1.0
	value: modelData.audio?.volume ?? 0.0
	onMoved: {
		if (modelData.audio) modelData.audio.volume = value;
}
	background: Rectangle {
		x: volSlider.leftPadding
		y: volSlider.topPadding + volSlider.availableHeight / 2 - height / 2
		width: volSlider.availableWidth
		height: 4
		radius: 2
		color: Theme.surface_variant

Rectangle {
	width: volSlider.visualPosition * parent.width
	height: parent.height
	radius: 2
	color: Theme.primary
 }
}
	handle: Rectangle {
		x: volSlider.leftPadding + volSlider.visualPosition * (volSlider.availableWidth - width)
		y: volSlider.topPadding + volSlider.availableHeight / 2 - height / 2 
		width: 12
		height: 12
		radius: 6
		color: Theme.primary


	}
       } 
      }
     }
    }
   }
  }
 }
}
