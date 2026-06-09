// ~/.config/quickshell/bar/components/SystemInfo.qml
import QtQuick
import QtQuick.Layouts
import Quickshell.Io 0.0

Item {
    height: 36
    implicitWidth: row.implicitWidth

    property string battery: "󰂄"
    property string batPercent: "??"
    property string wifi: "󰤨"
    property string wifiName: "..."
    property string volume: "󰕾"
    property string volPercent: "??"

    Process {
        id: batProc
        command: ["bash", "-c", "cat /sys/class/power_supply/BAT0/capacity 2>/dev/null || echo '??'"]
        running: true
        stdout: SplitParser {
            onRead: data => {
                batPercent = data.trim()
                const val = parseInt(data.trim())
                if (val > 90) battery = "󰁹"
                else if (val > 70) battery = "󰂀"
                else if (val > 50) battery = "󰁾"
                else if (val > 30) battery = "󰁼"
                else battery = "󰁺"
            }
        }
    }

    Timer {
        interval: 30000
        running: true
        repeat: true
        onTriggered: batProc.running = true
    }

    Process {
        id: wifiProc
        command: ["bash", "-c", "iwctl station wlan0 show 2>/dev/null | grep 'Connected network' | awk '{print $3}' || echo '---'"]
        running: true
        stdout: SplitParser {
            onRead: data => {
                const name = data.trim()
                wifiName = name === "" ? "---" : name
                wifi = name === "---" ? "󰤭" : "󰤨"
            }
        }
    }

    Timer {
        interval: 10000
        running: true
        repeat: true
        onTriggered: wifiProc.running = true
    }

    Process {
        id: volProc
        command: ["bash", "-c", "wpctl get-volume @DEFAULT_AUDIO_SINK@ | awk '{printf \"%d\", $2 * 100}'"]
        running: true
        stdout: SplitParser {
            onRead: data => {
                volPercent = data.trim()
                const val = parseInt(data.trim())
                if (val === 0) volume = "󰖁"
                else if (val < 50) volume = "󰕿"
                else volume = "󰕾"
            }
        }
    }

    Timer {
        interval: 2000
        running: true
        repeat: true
        onTriggered: volProc.running = true
    }

    Row {
        id: row
        anchors.left: parent.left
        anchors.verticalCenter: parent.verticalCenter
        spacing: 12

        Text {
            color: "#ffffff"
            font.family: "JetBrainsMono Nerd Font"
            font.pixelSize: 13
            text: wifi + " " + wifiName
        }

        Text {
            color: "#ffffff"
            font.family: "JetBrainsMono Nerd Font"
            font.pixelSize: 13
            text: battery + " " + batPercent + "%"
        }

        Text {
            color: "#ffffff"
            font.family: "JetBrainsMono Nerd Font"
            font.pixelSize: 13
            text: volume + " " + volPercent + "%"
        }
    }
}