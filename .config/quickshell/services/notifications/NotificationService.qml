// NotificationService.qml
pragma Singleton

import QtQuick
import Quickshell
import Quickshell.Io
import Quickshell.Hyprland
import Quickshell.Services.Notifications

Singleton {
    id: notifService

    // Notification daemon server
    readonly property var server: NotificationServer {
        id: server

        // Capabilities
        bodySupported: true
        imageSupported: true
        bodyMarkupSupported: true
        actionsSupported: true
        inlineReplySupported: false

        onNotification: notif => {
            notif.tracked = true;

            const comp = notifComp.createObject(notifService, {
                isPopupOpen: notifService.should_popup(),
                notification: notif
            });
            notifService.add(comp);

            console.log(comp);
            console.log("Lista: ", notifService.list);
            console.log("Popup: ", notifService.popups);
        }
    }

    // ------------ Notification history
    property list<NotificationData> list: []
    readonly property list<NotificationData> notClosed: list.filter(n => !n.isClosed)
    readonly property list<NotificationData> popups: list.filter(n => n.isPopupOpen)

    function removeNotification(n): void {
        list = list.filter(notif => notif !== n);
    }

    function add(n): void {
        list = [n, ...list];
    }

    function hasNotification(n): bool {
        return list.includes(n);
    }

    function hasNotifications(): bool {
        return list.length > 0;
    }

    function clearHistory(): void {
        for (const notif of list.slice())
            notif.close();
    }
    
    // ------------ Notification state properties
    PersistentProperties {
        id: persist
        reloadableId: "persistedNotifStates"
        property bool isCenterOpen: false
        property bool dnd: false
    }
    property alias isCenterOpen: persist.isCenterOpen
    property alias dnd: persist.dnd

    function hasFullscreen(): bool {
        for (const monitor of Hyprland.monitors.values) {
            if (monitor?.activeWorkspace?.toplevels.values.some(t => t.lastIpcObject.fullscreen > 1))
                return true;
        }
        return false;
    }

    function toggle_center() {
        persist.isCenterOpen = !persist.isCenterOpen;
    }

    function toggle_dnd() {
        persist.dnd = !persist.dnd;
    }

    function should_popup() {
        if (persist.dnd || persist.isCenterOpen)
            return false;
        if (hasFullscreen())
            return false;
        return true;
    }

    IpcHandler {
        target: "notifications"

        function toggle(): void {
            notifService.toggle_center();
        }

        function toggleDnd(): void {
            notifService.toggle_dnd();
        }
    }

    // Auxiliary component
    Component {
        id: notifComp
        NotificationData {}
    }
}
