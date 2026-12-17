import QtQuick
import QtQuick.Layouts
import Quickshell.Hyprland


RowLayout {
	id: workspacesRoot
	spacing: 6	

Repeater {
	model : 5
	delegate: 
Item {
	required property int index
	property bool active: Hyprland.focusedWorkspace !== null && Hyprland.focusedWorkspace.id === (index + 1)
	Layout.preferredWidth: dot.width + 4
	Layout.preferredHeight: 24
Rectangle {
	id: dot
	anchors.centerIn: parent
	height: 18
	width: active ? 36 : 18
	radius: 9
	color: active
		? Theme.primary 
		: Theme.secondary_container
	opacity: active ? 1.0 : 0.7

	Behavior on width {
		NumberAnimation {
			duration: 180
			easing.type: Easing.OutCubic
 }
}
	Behavior on color {
		ColorAnimation { duration: 150 }
 }

	Behavior on opacity {
		NumberAnimation { duration: 150 }
 }
}

MouseArea {
	anchors.fill: parent
	cursorShape : Qt.PointingHandCursor
	onClicked: {
	Hyprland.dispatch(`hl.dsp.focus({ workspace = ${index + 1} })`)
 }
}
  }
 }
}
