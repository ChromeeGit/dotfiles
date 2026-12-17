import QtQuick
import QtQuick.Layouts
import Quickshell
import Quickshell.Io
import Quickshell.Hyprland

RowLayout {
	id: powerRoot
	readonly property bool isPanelOpen: Theme.activePopup === "power"
	readonly property bool keepOpen: Theme.barHovered || popupHover.hovered

onKeepOpenChanged: {
	if (keepOpen) {
		closeTimer.stop();
	} else if (isPanelOpen) {
		closeTimer.restart();
 }
}

Process {
	id: powerProc
}

Timer {
	id: closeTimer
	interval: 220
	repeat: false
	onTriggered: {
		if (!powerRoot.keepOpen && powerRoot.isPanelOpen) {
			Theme.closePopups();
  }
 }
}

HyprlandFocusGrab {
	windows: powerButtonRect.QsWindow.window
		? [powerPopup, powerButtonRect.QsWindow.window]
		: [powerPopup]
	active: powerRoot.isPanelOpen
	onCleared: Theme.closePopups()
}

Rectangle {
	id: powerButtonRect
	Layout.preferredWidth: Theme.buttonWidth
	Layout.preferredHeight: Theme.buttonHeight
	radius: Theme.buttonRadius
	color: (powerRoot.isPanelOpen || btnHover.hovered)
		? Theme.surface_variant
		: "transparent"

	Behavior on color {
		ColorAnimation { duration: 150 }
}

HoverHandler {
	id: btnHover
}

Text {
	anchors.centerIn: parent
	text: "󰐥"
	color: Theme.primary
	font.family: Theme.iconFont
	font.pixelSize: Theme.fontSizeIcon

	Behavior on color {
		ColorAnimation { duration: 150 }
 }
}

MouseArea {
	anchors.fill: parent
	cursorShape: Qt.PointingHandCursor
	onClicked: {
		Theme.togglePopup("power");
		closeTimer.stop();
  }
 }
}

PopupWindow {
	id: powerPopup
	visible: powerRoot.isPanelOpen
	anchor.item: powerButtonRect
	anchor.edges: Edges.Bottom | Edges.Right
	anchor.gravity: Edges.Bottom | Edges.Left
	anchor.margins.top: 8
	color: "transparent"

	implicitWidth: 190
	implicitHeight: popupContent.implicitHeight + 20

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
	anchors.margins: 10
	spacing: 4

Repeater {
	model: [
		{ label: "Power Off", icon: "󰐥", cmd: ["systemctl", "poweroff"] },
		{ label: "Restart",   icon: "󰜉", cmd: ["systemctl", "reboot"] },
		{ label: "Log Out",   icon: "󰍃", cmd: ["hyprctl", "dispatch", "hl.dsp.exit()"] }]

	delegate: Rectangle {
		id: rowRect
		required property var modelData
		Layout.fillWidth: true
		Layout.preferredHeight: 36
		radius: 7

		color: itemMouse.containsMouse
			? Theme.surface_variant
			: "transparent"

		Behavior on color {
			ColorAnimation { duration: 150 }
}

Rectangle {
	anchors.left: parent.left
	anchors.leftMargin: 4
	anchors.verticalCenter: parent.verticalCenter
	width: 3
	height: itemMouse.containsMouse ? 18 : 0
	radius: 2
	color: Theme.primary

	Behavior on height {
		NumberAnimation {
			duration: 150
			easing.type: Easing.OutCubic
  }
 }
}

RowLayout {
	anchors.fill: parent
	anchors.leftMargin: itemMouse.containsMouse ? 16 : 10
	anchors.rightMargin: 10
	spacing: 10

	Behavior on anchors.leftMargin {
		NumberAnimation {
			duration: 150
			easing.type: Easing.OutCubic
 }
}

Text {
	text: modelData.icon
	color: itemMouse.containsMouse
		? Theme.primary
		: Theme.on_surface_variant
	font.family: Theme.iconFont
	font.pixelSize: Theme.fontSizeIcon
	scale: itemMouse.containsMouse ? 1.15 : 1.0

	Behavior on scale {
		NumberAnimation {
			duration: 150
			easing.type: Easing.OutCubic
 }
}
	Behavior on color {
		ColorAnimation { duration: 150 }
 }
}

Text {
	text: modelData.label
	color: itemMouse.containsMouse
		? Theme.primary
		: Theme.on_surface
	font.family: Theme.font
	font.pixelSize: Theme.fontSizeMd
	Layout.fillWidth: true

	Behavior on color {
		ColorAnimation { duration: 150 }
  }
 }
}

MouseArea {
	id: itemMouse
	anchors.fill: parent
	z: 1
	hoverEnabled: true
	cursorShape: Qt.PointingHandCursor
	onClicked: {
		Theme.closePopups();
		powerProc.command = modelData.cmd;
		powerProc.running = false;
		powerProc.running = true;
       }
      }
     }
    }
   }
  }
 }
}
