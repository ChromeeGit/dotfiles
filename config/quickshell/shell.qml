import QtQuick
import QtQuick.Layouts
import Quickshell
import Quickshell.Wayland

ShellRoot {
    id: root
Component.onCompleted: console.log("Theme test -> surface:", Theme.surface, "primary:", Theme.primary)
PanelWindow { 
	WlrLayershell.namespace: "quickshell-bar"
	anchors { top: true; left: true; right: true }
        implicitHeight: 34
        color: "transparent"
Rectangle {
	anchors.fill: parent
	color: Qt.alpha(Theme.surface, 0.65)

Rectangle {
	anchors { left: parent.left; right: parent.right; bottom: parent.bottom }
	height: 1
	color: Theme.on_surface
	opacity: 0.12
}

RowLayout {
	anchors.fill: parent
	anchors.leftMargin: 14
	anchors.rightMargin: 7
	spacing: 0

	
//path: /home/matteo/.config/quickshell/Workspaces.qml
Workspaces { 
	Layout.alignment: Qt.AlignVCenter
}
Item {
	Layout.fillWidth: true
}

//path: /home/matteo/.config/quickshell/WifiWidget.qml
WifiWidget { 
	Layout.alignment: Qt.AlignVCenter
}

//path: /home/matteo/.config/quickshell/VolumeWidget.qml
VolumeWidget { 
	Layout.alignment: Qt.AlignVCenter
}

//path: /home/matteo/.config/quickshell/PowerMenu.qml
PowerMenu {
	Layout.alignment: Qt.AlignVCenter
}
}
//path: /home/matteo/.config/quickshell/Clock.qml
Clock { 
	anchors.centerIn: parent

}

  }
  }
 }
   


