import QtQuick
import QtQuick.Layouts
import Quickshell.Hyprland
import qs.config
import qs.components

RowLayout {
    id: workspacesRow
    spacing: Config.sizes.margins.normal

    Repeater {
        model: Hyprland.workspaces

        WorkspaceButton {
            required property var modelData
            workspace: modelData
        }
    }

}
