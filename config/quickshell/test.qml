import QtQuick
import Quickshell
import Quickshell.Io

ShellRoot {
    id: root

    FileView {
        id: colorFile
        path: "/home/matteo/.cache/skwd-wall-v2/colors.json"
        blockLoading: true
        watchChanges: true
        onFileChanged: colorFile.reload()
    }

    property var colors: (function() {
        try {
            var txt = colorFile.text();
            if (!txt || txt.trim().length === 0) return {};
            return JSON.parse(txt);
        } catch (e) {
            return {};
        }
    })()

    PanelWindow {
        // Anchored to the bottom so it doesn't cover your top bar
        anchors {
            bottom: true
            left: true
            right: true
        }
        implicitHeight: 64
        color: "transparent"

        Row {
            anchors.centerIn: parent
            spacing: 12

             Rectangle {
    width: 300; height: 40; radius: 10

    gradient: Gradient {
        orientation: Gradient.Horizontal

        GradientStop {
            position: 0.0
            color: Qt.lighter(Qt.alpha(root.colors.surfaceContainer, 0.85), 1.4)
        }
        GradientStop {
            position: 0.5
            color: Qt.alpha(root.colors.surfaceContainer, 0.85)
        }
        GradientStop {
            position: 1.0
            color: Qt.lighter(Qt.alpha(root.colors.surfaceContainer, 0.85), 1.4)
    }
}}}}}
