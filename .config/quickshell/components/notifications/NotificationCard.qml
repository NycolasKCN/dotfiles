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
    readonly property color accentColor: root.highlightColor

    // --- Ações da notificação ---
    // root.n.actions é a list<var> do NotificationData: [{ identifier, text, invoke() }].
    // Só entram as ações com texto (a ação "default" do protocolo costuma vir sem rótulo).
    readonly property var actionList: {
        const out = []
        const src = root.n.actions
        if (src) {
            for (let i = 0; i < src.length; i++) {
                if (src[i].text)
                    out.push(src[i])
            }
        }
        return out
    }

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
                    anchors.margins: -5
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
            Layout.topMargin: Config.sizes.margin.large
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

        // Botões de ação: 2 colunas; se sobrar um botão sozinho na última
        // linha, ele ocupa a linha inteira (1 ação = largura total, 2 = lado a lado)
        GridLayout {
            id: actionsGrid
            Layout.fillWidth: true
            Layout.topMargin: Config.sizes.margins.large
            visible: root.actionList.length > 0

            columns: 2
            columnSpacing: Config.sizes.margins.normal
            rowSpacing: Config.sizes.margins.normal
            uniformCellWidths: true

            Repeater {
                model: root.actionList

                Rectangle {
                    id: actionButton
                    required property var modelData
                    required property int index

                    readonly property bool isLastOdd: index === root.actionList.length - 1
                                                      && root.actionList.length % 2 === 1

                    Layout.fillWidth: true
                    Layout.columnSpan: isLastOdd ? 2 : 1
                    implicitHeight: actionLabel.implicitHeight + Config.sizes.margins.normal * 2

                    radius: Config.sizes.radius.medium
                    color: Qt.rgba(root.accentColor.r, root.accentColor.g, root.accentColor.b,
                                   actionArea.pressed ? 0.28 : actionArea.containsMouse ? 0.18 : 0.08)
                    border {
                        width: Config.sizes.border
                        color: Qt.darker(root.highlightColor, 2)
                    }

                    Behavior on color { ColorAnimation { duration: 120 } }

                    Text {
                        id: actionLabel
                        anchors {
                            left: parent.left
                            right: parent.right
                            verticalCenter: parent.verticalCenter
                            margins: Config.sizes.margins.medium
                        }
                        horizontalAlignment: Text.AlignHCenter
                        elide: Text.ElideRight
                        text: actionButton.modelData.text
                        color: actionArea.containsMouse ? root.highlightColor : Config.colors.fg
                        font: Typography.caption
                    }

                    MouseArea {
                        id: actionArea
                        anchors.fill: parent
                        hoverEnabled: true
                        cursorShape: Qt.PointingHandCursor
                        onClicked: {
                            // lido antes do invoke(): o close() destrói o NotificationData
                            const keep = root.n.resident
                            actionButton.modelData.invoke()

                            // resident: só fecha o popup e mantém no center;
                            // senão a ação "consome" a notificação (como no padrão do protocolo)
                            if (keep)
                                root.n.closePopup()
                            else
                                root.n.close()
                        }
                    }
                }
            }
        }
    }
}
