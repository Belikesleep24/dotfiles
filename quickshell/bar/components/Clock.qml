// ~/.config/quickshell/bar/components/Clock.qml
import QtQuick

Item {
    width: timeText.width
    height: 36

    Text {
        id: timeText
        anchors.centerIn: parent
        color: "#ffffff"
        font.family: "JetBrainsMono Nerd Font"
        font.pixelSize: 13
        font.weight: Font.Medium
        text: Qt.formatDateTime(new Date(), "hh:mm")
    }

    Timer {
        interval: 1000
        running: true
        repeat: true
        onTriggered: timeText.text = Qt.formatDateTime(new Date(), "hh:mm")
    }
}