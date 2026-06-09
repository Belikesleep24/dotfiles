// ~/.config/quickshell/bar/components/Media.qml
import QtQuick
import Quickshell.Io 0.0

Item {
    implicitHeight: 28
    implicitWidth: Math.min(mediaText.implicitWidth, 220)
    clip: true

    property string mediaInfo: ""
    property bool hasMedia: mediaInfo !== ""

    Process {
        id: mediaProc
        command: ["bash", "-c", "playerctl metadata --format '{{artist}} - {{title}}' 2>/dev/null || echo ''"]
        running: true
        stdout: SplitParser {
            onRead: data => { mediaInfo = data.trim() }
        }
    }

    Timer {
        interval: 3000
        running: true
        repeat: true
        onTriggered: mediaProc.running = true
    }

    // Scroll animado si el texto es largo
    Item {
        anchors.fill: parent
        clip: true

        Text {
            id: mediaText
            anchors.verticalCenter: parent.verticalCenter
            color: Qt.rgba(1, 1, 1, 0.65)
            font.family: "JetBrainsMono Nerd Font"
            font.pixelSize: 11
            font.letterSpacing: 0.3
            text: hasMedia ? "󰎆  " + mediaInfo : ""

            Behavior on text {
                SequentialAnimation {
                    NumberAnimation { target: mediaText; property: "opacity"; to: 0; duration: 150 }
                    PropertyAction  { target: mediaText; property: "text" }
                    NumberAnimation { target: mediaText; property: "opacity"; to: 1; duration: 150 }
                }
            }

            // Scroll si es muy largo
            property bool shouldScroll: implicitWidth > 220
            x: shouldScroll ? scrollAnim.running ? -(implicitWidth - 200) : 0 : 0

            NumberAnimation {
                id: scrollAnim
                target: mediaText
                property: "x"
                from: 0
                to: -(mediaText.implicitWidth - 200)
                duration: mediaText.implicitWidth * 18
                easing.type: Easing.InOutSine
                running: mediaText.shouldScroll
                loops: Animation.Infinite
            }
        }
    }

    // Fade edges cuando hay scroll
    Rectangle {
        visible: mediaText.shouldScroll
        anchors.right: parent.right
        width: 0
        height: parent.height
        gradient: Gradient {
            orientation: Gradient.Horizontal
            GradientStop { position: 0.0; color: "transparent" }
            GradientStop { position: 1.0; color: Qt.rgba(0.03, 0.03, 0.05, 0.75) }
        }
    }
}