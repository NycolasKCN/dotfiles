pragma Singleton

import QtQuick
import Quickshell
import Quickshell.Io
import Quickshell.Hyprland

Singleton {
    id: centerService

    PersistentProperties {
        id: persist
        reloadableId: "persistedControlCernter"
        property bool isCenterOpen: false
    }
    property alias isCenterOpen: persist.isCenterOpen

    function toggle_center() {
        persist.isCenterOpen = !persist.isCenterOpen;
    }

    IpcHandler {
        target: "control-center"

        function toggle(): void {
            centerService.toggle_center();
        }
    }

}
