//@ pragma UseQApplication

import QtQuick
import Quickshell
import qs.bar
import qs.components.osd
import qs.components.notifications
import qs.config

ShellRoot {
    id: shellRoot

    // Status Bar
    Loader {
        active: true
        sourceComponent: Variants {
            model: Quickshell.screens.filter(screen => {
                if (Config.bar.showInAllMonitors || Config.bar.monitors.length === 0) {
                    return true;
                }

                return Config.bar.monitors.includes(screen.name);
            })

            Bar {
                required property var modelData
                screen: modelData
            }
        }
    }

    Loader {
        active: true
        sourceComponent: Notifications {}
    }

    Loader {
        active: true
        sourceComponent: Osd {}
    }
}
