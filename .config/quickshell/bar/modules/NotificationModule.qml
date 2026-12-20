import QtQuick
import Quickshell
import qs.config
import qs.utils
import qs.services.notifications
import qs.services.controlcenter

MouseArea {
    id: root
    acceptedButtons: Qt.LeftButton | Qt.RightButton
    implicitWidth: label.implicitWidth
    implicitHeight: label.implicitHeight

    Text {
        id: label
        anchors.centerIn: parent
        font: Typography.body
        color: Config.colors.primary
        text: {
            if (NotificationService.dnd) {
                return Config.notifications.icons.dnd;
            }
            return NotificationService.hasNotifications() ? Config.notifications.icons.notification : Config.notifications.icons.def;
        }
    }

    onClicked: mouse => {
        if (mouse.button == Qt.LeftButton) {
            NotificationService.toggle_dnd();
        } else if (mouse.button == Qt.RightButton) {
            ControlCenterService.toggle_center();
        }
    }
}
