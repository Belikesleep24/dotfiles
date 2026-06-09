import Quickshell
import Quickshell.Wayland 0.0
import QtQuick
import QtQuick.Layouts
import "./components"

PanelWindow {
    id: root
    anchors {
        top: true
        left: true
        right: true
    }
    height: 44
    color: "transparent"
    exclusiveZone: height

    Rectangle {
        id: bg
        anchors.fill: parent
        color: Qt.rgba(0.03, 0.03, 0.05, 0.75)
        opacity: 0

        NumberAnimation on opacity {
            from: 0; to: 1
            duration: 500
            easing.type: Easing.OutCubic
            running: true
        }

        Rectangle {
            anchors.bottom: parent.bottom
            anchors.left: parent.left
            anchors.right: parent.right
            height: 1
            color: Qt.rgba(0, 0, 0, 0.4)
        }

        // LEFT — fijo a la izquierda
        Row {
            anchors.left: parent.left
            anchors.leftMargin: 14
            anchors.verticalCenter: parent.verticalCenter
            spacing: 8

            Workspaces {}

            Rectangle { width: 1; height: 16; color: Qt.rgba(1,1,1,0.07); anchors.verticalCenter: parent.verticalCenter }

            SysTray {}

            Rectangle { width: 1; height: 16; color: Qt.rgba(1,1,1,0.07); anchors.verticalCenter: parent.verticalCenter }

            ActiveWindow {}
        }

        // CENTER — absolutamente centrado
        Row {
            anchors.centerIn: parent
            spacing: 10

            Rectangle {
                implicitHeight: 28
                implicitWidth: mediaRow.implicitWidth + 20
                radius: 6
                color: Qt.rgba(1, 1, 1, 0.05)
                border.color: Qt.rgba(1, 1, 1, 0.07)
                border.width: 1
                anchors.verticalCenter: parent.verticalCenter

                Behavior on implicitWidth {
                    NumberAnimation { duration: 280; easing.type: Easing.OutCubic }
                }

                Row {
                    id: mediaRow
                    anchors.centerIn: parent
                    spacing: 6

                    Rectangle {
                        width: 4; height: 4
                        radius: 2
                        color: "#ffffff"
                        opacity: 0.4
                        anchors.verticalCenter: parent.verticalCenter

                        SequentialAnimation on opacity {
                            running: true
                            loops: Animation.Infinite
                            NumberAnimation { to: 0.1; duration: 900; easing.type: Easing.InOutSine }
                            NumberAnimation { to: 0.4; duration: 900; easing.type: Easing.InOutSine }
                        }
                    }

                    Media { anchors.verticalCenter: parent.verticalCenter }
                }
            }

            Rectangle {
                width: 1; height: 16
                color: Qt.rgba(1,1,1,0.07)
                anchors.verticalCenter: parent.verticalCenter
            }

            Cava { anchors.bottom: parent.bottom }
        }

        // RIGHT — fijo a la derecha
        Row {
            anchors.right: parent.right
            anchors.rightMargin: 14
            anchors.verticalCenter: parent.verticalCenter
            spacing: 8

            SystemInfo {}

            Rectangle { width: 1; height: 16; color: Qt.rgba(1,1,1,0.07); anchors.verticalCenter: parent.verticalCenter }

            Rectangle {
                implicitHeight: 28
                implicitWidth: clockItem.implicitWidth + 20
                radius: 6
                color: Qt.rgba(1, 1, 1, 0.05)
                border.color: Qt.rgba(1, 1, 1, 0.07)
                border.width: 1
                anchors.verticalCenter: parent.verticalCenter

                Clock {
                    id: clockItem
                    anchors.centerIn: parent
                }
            }
        }
    }
}
