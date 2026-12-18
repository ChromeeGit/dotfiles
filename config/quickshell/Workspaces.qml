import QtQuick
import QtQuick.Layouts
import Quickshell.Io


RowLayout {
	id: workspacesRoot
	spacing: 6	
	property int activeWorkspace: 1
	property var workspaceMap: ({})

Process {
	id: niriEvents
	command: ["niri", "msg", "--json", "event-stream"]
	running: true

stdout: SplitParser {
	onRead: data => {
		try {
			const event = JSON.parse(data);
			if (event.WorkspacesChanged) {
				let map = {};
				for (const ws of event.WorkspacesChanged.workspaces) {
					map[ws.id] = ws.idx;
					if (ws.is_focused) {
						workspacesRoot.activeWorkspace = ws.idx;
					}
				}
				workspacesRoot.workspaceMap = map;
			} else if (event.WorkspaceActivated && event.WorkspaceActivated.focused) {
				const idx = workspacesRoot.workspaceMap[event.WorkspaceActivated.id];
				if (idx !== undefined) {
					workspacesRoot.activeWorkspace = idx;
				}
			}
		} catch (e) {}
  }
 }
}

Process {
	id: focusProc
}

Repeater {
	model : 5 
	delegate: 
Item {
	required property int index
	property bool active: workspacesRoot.activeWorkspace === (index + 1)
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
	focusProc.command = ["niri", "msg", "action", "focus-workspace", String(index + 1)];
	focusProc.running = false;
	focusProc.running = true;
 }
}
  }
 }
}
