// ~/.config/quickshell/bar/components/Cava.qml
import QtQuick
import Quickshell.Io 0.0

Item {
    width: 120
    height: 36
    property var bars: []
    property int barCount: 20

    Process {
        id: cavaProcess
        command: ["bash", "-c",
            "cava -p /dev/stdin <<'EOF'\n" +
            "[general]\nbars=" + barCount + "\n[output]\nmethod=raw\nraw_target=/dev/stdout\ndata_format=ascii\nascii_max_range=20\n" +
            "EOF"
        ]
        running: true
        stdout: SplitParser {
            onRead: data => {
                const nums = data.trim().split(";").filter(s => s !== "").map(Number)
                if (nums.length > 0) bars = nums
            }
        }
    }

    Row {
        anchors.bottom: parent.bottom
        anchors.horizontalCenter: parent.horizontalCenter
        spacing: 2

        Repeater {
            model: barCount
            delegate: Rectangle {
                width: 3
                height: Math.max(2, (bars[index] ?? 0) / 20 * 28)
                anchors.bottom: parent.bottom
                radius: 2
                color: "#ffffff"
                opacity: 0.85
                Behavior on height {
                    NumberAnimation { duration: 80; easing.type: Easing.OutCubic }
                }
            }
        }
    }
}