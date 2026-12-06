import Quickshell.Hyprland
import Quickshell.Io
import Quickshell
import QtQuick
import qs.services.notifications

// NOTIFICATION TODO'S
// TODO: Add button for actions
// FIX: new notifications show on top of the center

Scope {
    id: root

    // Notification visual components
    NotificationArea {
        notifications: NotificationService.popups
        visible: !NotificationService.isCenterOpen
    }

    NotificationCenter {
        id: notificationCenter

        notifications: NotificationService.notClosed
        visible: NotificationService.isCenterOpen
        HyprlandFocusGrab {
            windows: [notificationCenter]
            active: NotificationService.isCenterOpen
            onCleared: {
                NotificationService.toggle_center();
            }
        }
    }

}
