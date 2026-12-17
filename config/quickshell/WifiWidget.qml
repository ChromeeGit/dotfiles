import QtQuick
import QtQuick.Layouts
import Quickshell
import Quickshell.Io

RowLayout {
	id: nmtuiRoot
	

Process {
	id: nmtuiProc
	command: ["kitty", "-e", "nmtui"]
	running: false
}

Rectangle {
	Layout.preferredWidth: Theme.buttonWidth 
	Layout.preferredHeight: Theme.buttonHeight
	radius: Theme.buttonRadius
	color: btnHover.hovered ? Theme.surface_variant : "transparent"
	
	Behavior on color {
		ColorAnimation { duration: 150 }
}
HoverHandler {
	id: btnHover
}

Text {
	anchors.centerIn: parent
	text: "󰖩"
	color: Theme.primary
	font.family: Theme.font
	font.pixelSize: Theme.fontSizeIcon

	Behavior on color {
		ColorAnimation { duration: 150 }
 }
}
MouseArea {
	anchors.fill: parent
	cursorShape: Qt.PointingHandCursor
	onClicked: {
		Theme.closePopups();
		nmtuiProc.running = false;
		nmtuiProc.running = true;
   }
  }
 }
}
