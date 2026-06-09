import Quickshell
import Quickshell.Io
import Quickshell.Wayland
import QtQuick

PanelWindow {
    id: root
    visible: false
    width: 700
    height: 420

    color: "transparent"
    exclusionMode: ExclusionMode.Ignore

    WlrLayershell.layer: WlrLayer.Overlay
    WlrLayershell.keyboardFocus: WlrKeyboardFocus.OnDemand

    Timer {
        interval: 100
        running: true
        repeat: true
        onTriggered: toggleCheck.running = true
    }

    Process {
        id: toggleCheck
        command: ["bash", "-c", "[ -f /tmp/qs-wallpaper-toggle ] && echo yes || echo no"]
        running: false
        stdout: SplitParser {
            onRead: function(line) {
                if (line.trim() === "yes") {
                    root.visible = !root.visible
                    removeToggle.running = true
                }
            }
        }
    }

    Process {
        id: removeToggle
        command: ["bash", "-c", "rm -f /tmp/qs-wallpaper-toggle"]
        running: false
    }

    Process {
        id: lsProc
        command: ["bash", "-c", "ls /home/guaro/Wallpapers/*.{jpg,jpeg,png,webp,gif} 2>/dev/null"]
        running: true
        stdout: SplitParser {
            onRead: function(line) {
                if (line.trim() !== "")
                    wallpaperModel.append({ path: line.trim() })
            }
        }
    }

    ListModel { id: wallpaperModel }

    Item {
        id: container
        anchors.centerIn: parent
        width: 700
        height: 420
        opacity: 0
        scale: 0.94

        NumberAnimation on opacity {
            id: fadeAnim
            from: 0; to: 1
            duration: 240
            easing.type: Easing.OutCubic
            running: false
        }

        NumberAnimation on scale {
            id: scaleAnim
            from: 0.94; to: 1
            duration: 240
            easing.type: Easing.OutCubic
            running: false
        }

        GridView {
            id: grid
            anchors.fill: parent
            anchors.margins: 8
            cellWidth: 226
            cellHeight: 148
            model: wallpaperModel
            clip: true
            flow: GridView.FlowLeftToRight

            delegate: Item {
                width: 220
                height: 142

                Rectangle {
                    id: card
                    anchors.centerIn: parent
                    width: 214
                    height: 136
                    radius: 0
                    color: "transparent"
                    clip: true

                    // Parallax: la imagen se mueve opuesta al scale
                    Image {
                        id: wallImg
                        anchors.centerIn: parent
                        // Imagen más grande que el card para el parallax
                        width: parent.width * 1.08
                        height: parent.height * 1.08
                        source: "file://" + model.path
                        fillMode: Image.PreserveAspectCrop
                        smooth: true
                        asynchronous: true
                        opacity: 0

                        // Parallax offset basado en hover
                        property real offsetX: 0
                        property real offsetY: 0

                        x: (parent.width - width) / 2 + offsetX
                        y: (parent.height - height) / 2 + offsetY

                        Behavior on offsetX {
                            NumberAnimation { duration: 300; easing.type: Easing.OutCubic }
                        }
                        Behavior on offsetY {
                            NumberAnimation { duration: 300; easing.type: Easing.OutCubic }
                        }

                        onStatusChanged: {
                            if (status === Image.Ready) fadeIn.start()
                        }
                        NumberAnimation {
                            id: fadeIn
                            target: wallImg
                            property: "opacity"
                            from: 0; to: 1
                            duration: 300
                            easing.type: Easing.OutCubic
                        }
                    }

                    // Scale del card en hover
                    transform: Scale {
                        id: cardScale
                        origin.x: card.width / 2
                        origin.y: card.height / 2
                        xScale: 1
                        yScale: 1

                        Behavior on xScale {
                            NumberAnimation { duration: 280; easing.type: Easing.OutCubic }
                        }
                        Behavior on yScale {
                            NumberAnimation { duration: 280; easing.type: Easing.OutCubic }
                        }
                    }

                    MouseArea {
                        id: hoverArea
                        anchors.fill: parent
                        hoverEnabled: true
                        cursorShape: Qt.PointingHandCursor

                        onEntered: {
                            cardScale.xScale = 1.06
                            cardScale.yScale = 1.06
                        }
                        onExited: {
                            cardScale.xScale = 1
                            cardScale.yScale = 1
                            wallImg.offsetX = 0
                            wallImg.offsetY = 0
                        }
                        onPositionChanged: function(mouse) {
                            if (containsMouse) {
                                // Parallax: imagen se mueve opuesta al cursor
                                var relX = (mouse.x / width - 0.5)
                                var relY = (mouse.y / height - 0.5)
                                wallImg.offsetX = -relX * 10
                                wallImg.offsetY = -relY * 10
                            }
                        }
                        onClicked: {
                            applyWall.command = ["bash", "/home/guaro/scripts/set-wallpaper.sh", model.path]
                            applyWall.running = true
                            root.visible = false
                        }
                    }
                }
            }
        }
    }

    onVisibleChanged: {
        if (visible) {
            fadeAnim.start()
            scaleAnim.start()
        }
    }

    Keys.onEscapePressed: root.visible = false

    Process {
        id: applyWall
        running: false
    }
}