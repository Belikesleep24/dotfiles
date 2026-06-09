import QtQuick
import QtQuick.Layouts
import Quickshell.Hyprland 0.0

Item {
    height: 26
    implicitWidth: row.implicitWidth

    Row {
        id: row
        anchors.centerIn: parent
        spacing: 4

        Repeater {
            model: 9
            delegate: Rectangle {
                property int wsId: index + 1
                property bool active: wsId === Hyprland.focusedWorkspace?.id
                property bool occupied: Hyprland.workspaces.values.some(ws => ws.id === wsId)

                width: 24
                height: 24
                radius: 0
                color: active
                    ? Qt.rgba(1, 1, 1, 0.88)
                    : occupied
                        ? Qt.rgba(1, 1, 1, 0.08)
                        : Qt.rgba(1, 1, 1, 0.03)

                border.color: active
                    ? "transparent"
                    : Qt.rgba(1, 1, 1, 0.06)
                border.width: 1

                Behavior on color {
                    ColorAnimation { duration: 180; easing.type: Easing.OutCubic }
                }

                Text {
                    anchors.centerIn: parent
                    text: wsId
                    font.family: "JetBrainsMono Nerd Font"
                    font.pixelSize: 10
                    font.weight: Font.Medium
                    color: active ? "#0a0a0f" : Qt.rgba(1, 1, 1, occupied ? 0.6 : 0.2)

                    Behavior on color {
                        ColorAnimation { duration: 180 }
                    }
                }

                MouseArea {
                    anchors.fill: parent
                    cursorShape: Qt.PointingHandCursor
                    onClicked: Hyprland.dispatch("workspace " + wsId)
                }
            }
        }
    }
}
