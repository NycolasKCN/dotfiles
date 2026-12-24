import QtQuick
import Quickshell
import Quickshell.Hyprland

Item {
    id: root

    property Component popupContent

    property bool opened: false
    property bool debug: false

    // Root the children components to 'triggerHolder'
    // and calculate the width end height
    default property alias trigger: triggerHolder.data
    implicitWidth: triggerHolder.childrenRect.width
    implicitHeight: {
        let h = 0;
        for (const c of triggerHolder.children)
            h = Math.max(h, c.implicitHeight > 0 ? c.implicitHeight : c.height);
        return h;
    }
    Item {
        id: triggerHolder
        anchors.fill: parent
    }

    // --------------- Functions ---------------
    function _log(msg) {
        if (debug) console.log("[PopupWrapper] " + msg);
    }

    function toggle(): void {
        _log("toggle view")
        root.opened = !root.opened
    }

    // Handle mouse clicks
    MouseArea {
        anchors.fill: parent
        acceptedButtons: Qt.LeftButton
        onClicked: {
            root.toggle();
        }
    }

    // PopupWindow for the popupContent
    PopupWindow {
        id: popup

        visible: root.opened

        color: "red"

        implicitWidth: 400
        implicitHeight: 200

        anchor.item: root
        anchor.edges: Edges.Bottom
        anchor.gravity: Edges.Bottom
    }

}
