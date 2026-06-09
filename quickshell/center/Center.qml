import Quickshell
import Quickshell.Wayland 0.0
import Quickshell.Io 0.0
import QtQuick

PanelWindow {
    id: root
    anchors.top: true
    anchors.left: true
    anchors.right: true
    height: 600
    color: "transparent"
    exclusionMode: ExclusionMode.Ignore

    WlrLayershell.layer: WlrLayer.Overlay
    WlrLayershell.keyboardFocus: WlrKeyboardFocus.OnDemand

    property bool centerVisible: false

    Timer { interval: 100; running: true; repeat: true; onTriggered: toggleCheck.running = true }
    Process {
        id: toggleCheck
        command: ["bash", "-c", "[ -f /tmp/qs-center-toggle ] && echo yes || echo no"]
        running: false
        stdout: SplitParser {
            onRead: function(line) {
                if (line.trim() === "yes") {
                    root.centerVisible = !root.centerVisible
                    removeToggle.running = true
                }
            }
        }
    }
    Process { id: removeToggle; command: ["bash", "-c", "rm -f /tmp/qs-center-toggle"]; running: false }

    Rectangle {
        id: panel
        anchors.top: parent.top
        anchors.topMargin: 44
        anchors.horizontalCenter: parent.horizontalCenter
        width: Math.min(parent.width - 32, 900)
        height: root.centerVisible ? 400 : 0
        color: Qt.rgba(0.03, 0.03, 0.05, 0.75)
        border.width: 0
        clip: true

        Behavior on height {
            NumberAnimation { duration: 420; easing.type: Easing.OutCubic }
        }

        // Header con X
        Rectangle {
            width: parent.width
            height: 36
            color: Qt.rgba(1,1,1,0.02)

            Rectangle {
                anchors.bottom: parent.bottom
                width: parent.width; height: 1
                color: Qt.rgba(1,1,1,0.05)
            }

Text {
                anchors.right: parent.right
                anchors.rightMargin: 16
                anchors.verticalCenter: parent.verticalCenter
                color: Qt.rgba(1,1,1,0.3)
                font.family: "JetBrainsMono Nerd Font"
                font.pixelSize: 14
                text: "✕"
                MouseArea {
                    anchors.fill: parent
                    cursorShape: Qt.PointingHandCursor
                    onClicked: root.centerVisible = false
                }
            }
        }
    }

    Keys.onEscapePressed: root.centerVisible = false
}
