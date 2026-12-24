import Quickshell
import Quickshell.Hyprland
import Quickshell.Wayland
import QtQuick
import QtQuick.Layouts
import qs.config
import qs.components.calendar
import qs.services.controlcenter
import qs.components.notifications
import qs.services.notifications

PanelWindow {
    id: root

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

    implicitWidth: Config.controlCenter.centerWidth
    color: "transparent"
    exclusionMode: ExclusionMode.Normal
    WlrLayershell.namespace: "quickshell:control-center"
    visible: ControlCenterService.isCenterOpen

    HyprlandFocusGrab {
        windows: [root]
        active: ControlCenterService.isCenterOpen
        onCleared: ControlCenterService.toggle_center()
    }

    // Rolagem do conjunto todo (só rola quando passa de maxHeight)
    Flickable {
        id: scroll
        anchors.fill: parent
        clip: true
        contentWidth: width
        contentHeight: column.implicitHeight
        boundsBehavior: Flickable.StopAtBounds

        ColumnLayout {
            id: column
            width: parent.width
            spacing: Config.sizes.margins.medium

            CalendarPanel {
                Layout.fillWidth: true
            }

            NotificationPanel {
                id: panel
                Layout.fillWidth: true
                notifications: NotificationService.notClosed
            }
        }
    }
}
