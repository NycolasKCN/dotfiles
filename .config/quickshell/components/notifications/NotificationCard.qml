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

    implicitHeight: content.implicitHeight + Config.sizes.margins.medium * 2
    radius: Config.sizes.radius.normal
    color: Config.colors.bg
    border {
        width: Config.sizes.border
        color: Qt.darker(highlightColor, 2)
    }

    ColumnLayout {
        id: content
        anchors {
            fill: parent
            margins: Config.sizes.margins.medium
        }
        spacing: 2


        // AppIcon + appname + close button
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

        // Notification body
        Text {
            Layout.fillWidth: true

            text: root.n.body
            visible: text !== ""

            wrapMode: Text.Wrap
            textFormat: Text.StyledText
            color: Config.colors.fg
            font: Typography.body
        }
    }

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
}
