import QtQuick
import Quickshell.Hyprland
import qs.config
import qs.utils

Rectangle {
    id: root
    required property HyprlandWorkspace workspace

    property string activeSpecial: ""

    Connections {
        target: Hyprland
        function onRawEvent(event) {
            if (event.name === "activespecial") {
                // Gets the name (e.g., "special:magic")
                root.activeSpecial = event.parse(2)[0];
            }
            const [name, monitor] = event.parse(2);

            if (monitor === root.workspace.monitor?.name) {
                root.activeSpecial = name;
            }
        }
    }

    function onClick() {
        const name = root.workspace.name;

        if (name.startsWith("special:")) {
            // Special workspaces are toggled by name, without the "special:" prefix
            Hyprland.dispatch(`hl.dsp.workspace.toggle_special("${name.slice("special:".length)}")`);
        } else {
            root.workspace.activate();
        }
    }

    readonly property bool isActive: workspace.focused || activeSpecial === workspace.name
    implicitWidth: 22
    implicitHeight: 20
    radius: Config.sizes.radius.normal
    color: isActive ? Config.colors.primary : Config.colors.bg

    Behavior on color {
        ColorAnimation {
            duration: 120
        }
    }

    Text {
        anchors.centerIn: parent
        text: Config.icons.workspace(root.workspace.name, root.workspace.id)
        color: root.isActive ? Config.colors.bg : Config.colors.primary

        font: Typography.bar
        // font.family: Config.fonts.primary
        // font.pointSize: Config.fonts.size.small
        // font.weight: Config.fonts.weight.medium

        Behavior on color {
            ColorAnimation {
                duration: 120
            }
        }
    }

    MouseArea {
        anchors.fill: parent
        onClicked: root.onClick()
    }
}
