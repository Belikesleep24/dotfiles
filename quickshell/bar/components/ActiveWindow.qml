import QtQuick
import Quickshell.Io 0.0

Item {
    height: 36
    implicitWidth: titleText.implicitWidth

    property string title: ""

    Process {
        id: titleProc
        command: ["bash", "-c", "hyprctl activewindow -j | python3 -c \"import sys,json; d=json.load(sys.stdin); print(d.get('title',''))\" 2>/dev/null || echo ''"]
        running: true
        stdout: SplitParser {
            onRead: function(d) { title = d.trim() }
        }
    }

    Timer {
        interval: 500; running: true; repeat: true
        onTriggered: titleProc.running = true
    }

    Text {
        id: titleText
        anchors.verticalCenter: parent.verticalCenter
        color: Qt.rgba(1,1,1,0.32)
        font.family: "JetBrainsMono Nerd Font"
        font.pixelSize: 11
        font.weight: Font.Bold
        text: title !== "" ? title : "—"
        elide: Text.ElideRight
        width: Math.min(implicitWidth, 220)
    }
}
