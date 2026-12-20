import Quickshell
import Quickshell.Wayland
import QtQuick
import QtQuick.Layouts
import QtQuick.Controls
import qs.utils
import qs.components
import qs.services.notifications
import qs.config

Rectangle {
    id: root
    required property list<NotificationData> notifications

    readonly property int quantNotif: root.notifications.length

    readonly property int bottomPadding: 20

    implicitWidth: Config.notifications.panelWidth
    implicitHeight: Math.min(column.implicitHeight + bottomPadding, Config.notifications.panelHeight)
    color: "transparent"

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
            bottomMargin: root.bottomPadding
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
                text: root.quantNotif > 0 ? `Notifications (${root.quantNotif})` : "Notifications"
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
        // Wrapper: o Layout (tamanho/margens) fica aqui, e os FadeEdge são irmãos do
        // Flickable. Se fossem filhos do Flickable, rolariam junto com o conteúdo.
        Item {
            id: listArea
            visible: root.notifications.length > 0
            Layout.fillWidth: true
            Layout.fillHeight: true
            Layout.preferredHeight: list.contentHeight
            Layout.leftMargin: Config.sizes.margins.big
            Layout.rightMargin: Config.sizes.margins.big
            Layout.bottomMargin: Config.sizes.margins.medium

            Flickable {
                id: list
                anchors.fill: parent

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

            FadeEdge {
                edge: Qt.TopEdge
                fadeColor: Config.colors.bg
                active: !list.atYBeginning
            }

            FadeEdge {
                edge: Qt.BottomEdge
                fadeColor: Config.colors.bg
                active: !list.atYEnd
            }
        }
    }
}
