import Quickshell
import Quickshell.Wayland
import QtQuick
import qs.config
import qs.bar
import qs.components

PanelWindow {
    WlrLayershell.namespace: "quickshell:bar"

    anchors {
        top: true
        left: true
        right: true
    }
    implicitHeight: screen.height
    exclusiveZone: Config.bar.height
    color: "transparent"
    mask: Region {
        item: barBackground
    }

    // Bar background
    Rectangle {
        id: barBackground
        anchors {
            top: parent.top
            left: parent.left
            right: parent.right
        }
        height: Config.bar.height
        color: Config.colors.bg

        // Bar Widgets
        Item {
            anchors {
                fill: parent
                leftMargin: Config.bar.leftMargin
                rightMargin: Config.bar.rightMargin
            }

            LeftModules {
                anchors {
                    left: parent.left
                    verticalCenter: parent.verticalCenter
                }
            }
            CenterModules {
                anchors.centerIn: parent
            }
            RightModules {
                anchors {
                    right: parent.right
                    verticalCenter: parent.verticalCenter
                }
            }
        }
    }

    // Corner decorations
    RoundCorner {
        corner: 0
        visible: Config.bar.corners.top
        anchors {
            top: barBackground.bottom
            left: parent.left
        }
    }
    RoundCorner {
        corner: 1
        visible: Config.bar.corners.top
        anchors {
            top: barBackground.bottom
            right: parent.right
        }
    }
    RoundCorner {
        corner: 3
        visible: Config.bar.corners.bottom
        anchors {
            bottom: parent.bottom
            left: parent.left
        }
    }
    RoundCorner {
        corner: 2
        visible: Config.bar.corners.bottom
        anchors {
            bottom: parent.bottom
            right: parent.right
        }
    }
}
