import Quickshell
import Quickshell.Wayland
import QtQuick.Layouts
import QtQuick
import QtQuick.Controls
import qs.utils
import qs.components
import qs.services.notifications
import qs.config

PanelWindow {
    id: root
    required property list<NotificationData> notifications

    anchors {
        right: true
        top: true
    }
    margins {
        right: Config.sizes.margins.medium
        top: Config.sizes.margins.medium
    }

    implicitWidth: Config.notifications.centerWidth
    implicitHeight: Math.min(column.implicitHeight + 20, Config.notifications.centerHeight)
    exclusionMode: ExclusionMode.Auto
    color: "transparent"
    WlrLayershell.namespace: "quickshell:notification_center"

    // Background
    Rectangle {
        anchors.fill: parent
        color: Config.colors.bg
        radius: Config.sizes.radius.big
        border {
            color: Qt.lighter(Config.colors.bg, 3)
            width: 0.5
        }
    }

    ColumnLayout {
        id: column
        anchors {
            fill: parent
            bottomMargin: 20
        }
        spacing: Config.sizes.margins.normal

        // 'Notifications' text and Clear all button
        RowLayout {
            Layout.topMargin: Config.sizes.margins.big
            Layout.leftMargin: Config.sizes.margins.big
            Layout.rightMargin: Config.sizes.margins.big

            Text {
                Layout.fillWidth: true
                Layout.alignment: Qt.AlignLeft | Qt.AlignVCenter
                color: Config.colors.primary

                font: Typography.title
                text: "Notifications"
            }

            Text {
                Layout.alignment: Qt.AlignRight | Qt.AlignVCenter
                text: "clear"
                font: Typography.body
                color: Config.colors.muted

                visible: root.notifications.length !== 0

                MouseArea {
                    anchors.fill: parent
                    onClicked: () => {
                        NotificationService.clearHistory();
                    }
                }
            }
        }

        HLineSeparator {
            Layout.leftMargin: Config.sizes.margins.big
            Layout.rightMargin: Config.sizes.margins.big
            Layout.fillWidth: true
        }

        Text {
            Layout.leftMargin: Config.sizes.margins.big
            Layout.rightMargin: Config.sizes.margins.big
            Layout.bottomMargin: Config.sizes.margins.big
            Layout.alignment: Qt.AlignCenter
            Layout.topMargin: Config.sizes.margins.normal
            font: Typography.title
            color: Config.colors.muted
            text: "No notifications"

            visible: root.notifications.length === 0
        }

        // Content
        // Flickable + Repeater em vez de ListView: o ListView reposiciona o
        // conteúdo (contentY/originY) quando um delegate muda de altura, e era
        // isso que fazia a lista subir ao expandir um card.
        Flickable {
            id: list
            visible: root.notifications.length > 0
            Layout.fillWidth: true
            Layout.fillHeight: true
            Layout.preferredHeight: contentHeight
            Layout.leftMargin: Config.sizes.margins.big
            Layout.rightMargin: Config.sizes.margins.big
            Layout.bottomMargin: Config.sizes.margins.medium

            clip: true
            contentWidth: width
            contentHeight: cards.implicitHeight
            boundsBehavior: Flickable.StopAtBounds

            ColumnLayout {
                id: cards
                width: list.width
                spacing: Config.sizes.margins.normal

                Repeater {
                    model: root.notifications

                    NotificationCard {
                        required property NotificationData modelData
                        Layout.fillWidth: true
                        n: modelData
                    }
                }
            }
        }
    }
}
