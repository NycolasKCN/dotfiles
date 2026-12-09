import QtQuick
import QtQuick.Layouts
import Quickshell.Services.Notifications
import qs.services.notifications
import qs.utils
import qs.config

Rectangle {
    id: root

    required property NotificationData n
    property string highlightColor: n.urgency == NotificationUrgency.Critical ? Config.colors.error : Config.colors.primary

    // --- Colapso do body ---
    property int collapsedLines: 4          // quantas linhas aparecem fechado
    property bool expanded: false
    property bool animateHeight: false      // só anima depois do primeiro clique

    readonly property real bodyLineHeight: bodyText.lineCount > 0 ? bodyText.implicitHeight / bodyText.lineCount : 0
    readonly property bool canExpand: bodyText.lineCount > collapsedLines
    // "color" converte a string do Config, aí dá pra usar .r/.g/.b no gradiente
    readonly property color bgColor: Config.colors.bg

    implicitHeight: content.implicitHeight + Config.sizes.margins.medium * 2
    radius: Config.sizes.radius.normal
    color: Config.colors.bg
    border {
        width: Config.sizes.border
        color: Qt.darker(highlightColor, 2)
    }

    // Declarado ANTES do conteúdo: fica por baixo, então o botão de expandir
    // recebe o clique primeiro. Cliques no resto do card caem aqui.
    MouseArea {
        anchors.fill: parent
        onClicked: {
            if (root.n.isPopupOpen) {
                root.n.closePopup()
            } else {
                root.n.close()
            }
        }
    }

    ColumnLayout {
        id: content
        anchors {
            top: parent.top
            left: parent.left
            right: parent.right
            margins: Config.sizes.margins.medium
        }
        spacing: 2

        // AppIcon + appname + hora + botão de expandir
        RowLayout {
            Layout.fillWidth: true
            Layout.bottomMargin: 1

            Image {
                Layout.preferredHeight: 18
                Layout.preferredWidth: 18
                Layout.alignment: Qt.AlignLeft
                fillMode: Image.PreserveAspectFit
                visible: source.toString() !== ""
                source: root.n.image || root.n.appIcon || ""
            }

            Text {
                text: root.n.appName
                Layout.horizontalStretchFactor: 1
                Layout.fillWidth: true
                elide: Text.ElideRight
                color: Config.colors.muted
                font: Typography.caption
            }

            Text {
                text: Qt.formatDateTime(n.time, "HH:mm")
                Layout.alignment: Qt.AlignLeft | Qt.AlignVCenter
                color: Config.colors.muted
                font: Typography.caption
            }

            // Botão de expandir/recolher
            Text {
                id: expandIcon
                visible: root.canExpand
                Layout.alignment: Qt.AlignVCenter
                text: "\uf078"
                color: expandArea.containsMouse ? Config.colors.fg : Config.colors.muted
                font: Typography.caption

                rotation: root.expanded ? 180 : 0
                // Behavior on rotation { NumberAnimation { duration: 200; easing.type: Easing.OutCubic } }

                MouseArea {
                    id: expandArea
                    anchors.fill: parent
                    anchors.margins: -4        // área de clique um pouco maior que o ícone
                    hoverEnabled: true
                    cursorShape: Qt.PointingHandCursor
                    onClicked: {
                        root.animateHeight = true
                        root.expanded = !root.expanded
                    }
                }
            }
        }

        RowLayout {
            Layout.fillWidth: true

            // Notification Title
            Text {
                text: root.n.summary
                Layout.horizontalStretchFactor: 1
                Layout.fillWidth: true
                elide: Text.ElideRight
                color: root.highlightColor
                font: Typography.title
            }
        }

        // Notification body (colapsável)
        Item {
            id: bodyContainer
            Layout.fillWidth: true
            visible: bodyText.text !== ""
            clip: true

            implicitHeight: (root.expanded || !root.canExpand)
                ? bodyText.implicitHeight
                : root.bodyLineHeight * root.collapsedLines

            // Behavior on implicitHeight {
            //     enabled: root.animateHeight
            //     NumberAnimation { duration: 200; easing.type: Easing.OutCubic }
            // }

            Text {
                id: bodyText
                anchors {
                    top: parent.top
                    left: parent.left
                    right: parent.right
                }

                text: root.n.body
                wrapMode: Text.Wrap
                textFormat: Text.StyledText
                color: Config.colors.fg
                font: Typography.body
            }

            // Fade para a cor do fundo, só quando está recolhido
            Rectangle {
                anchors {
                    left: parent.left
                    right: parent.right
                    bottom: parent.bottom
                }
                height: root.bodyLineHeight * 1.1
                visible: root.canExpand
                opacity: root.expanded ? 0 : 1
                // Behavior on opacity { NumberAnimation { duration: 200 } }

                gradient: Gradient {
                    GradientStop { position: 0.0; color: Qt.rgba(root.bgColor.r, root.bgColor.g, root.bgColor.b, 0) }
                    GradientStop { position: 1.0; color: root.bgColor }
                }
            }
        }
    }
}
