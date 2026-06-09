// ~/.config/quickshell/bar/components/SysTray.qml
import QtQuick
import QtQuick.Layouts
import Quickshell 0.0
import Quickshell.Services.SystemTray 0.0

Item {
    height: 36
    width: trayRow.width

    Row {
        id: trayRow
        anchors.centerIn: parent
        spacing: 6

        Repeater {
            model: SystemTray.items

            delegate: Image {
                width: 18
                height: 18
                anchors.verticalCenter: parent.verticalCenter
                source: modelData.icon
                smooth: true

                MouseArea {
                    anchors.fill: parent
                    onClicked: modelData.activate()
                }
            }
        }
    }
}