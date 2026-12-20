import Quickshell
import Quickshell.Wayland
import QtQuick
import QtQuick.Layouts
import qs.services.notifications
import qs.services.controlcenter
import qs.config

PanelWindow {
    id: root
    required property list<NotificationData> notifications

    anchors {
        right: true
        top: true
        bottom: true
    }
    margins {
        right: Config.sizes.margins.medium
        top: Config.sizes.margins.medium
        bottom: Config.sizes.margins.medium
    }

    implicitWidth: Config.notifications.width
    implicitHeight: column.implicitHeight
    visible: root.notifications.length > 0 || ControlCenterService.isCenterOpen
    color: "transparent"
    exclusionMode: ExclusionMode.Normal
    WlrLayershell.namespace: "quickshell:notification-area"

    ColumnLayout {
        id: column
        width: parent.width
        spacing: Config.sizes.margins.small

        Repeater {
            model: root.notifications

            NotificationCard {
                Layout.fillWidth: true
                required property NotificationData modelData
                n: modelData
            }
        }
    }
}
