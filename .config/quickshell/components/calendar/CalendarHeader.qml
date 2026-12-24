import QtQuick
import QtQuick.Layouts
import qs.config
import qs.components.calendar
import qs.utils

RowLayout {
    id: root

    required property int month
    required property int year

    signal previous
    signal next
    signal refresh

    spacing: Config.sizes.margins.medium

    CalendarButton {
        text: "‹"
        onClicked: root.previous()
    }

    Text {
        Layout.fillWidth: true
        horizontalAlignment: Text.AlignHCenter
        text: `${Qt.locale("pt_BR").monthName(root.month)} ${root.year}`
        color: Config.colors.fg
        font {
            family: Typography.title.family
            pixelSize: Typography.title.pixelSize
            weight: Typography.title.weight
            capitalization: Font.Capitalize
        }
    }

    CalendarButton {
        text: "›"
        onClicked: root.next()
    }

    CalendarButton {
        text: "\udb81\udc50"
        border.width: Config.sizes.border
        border.color: Qt.alpha(Config.colors.fg, 0.3)
        onClicked: root.refresh()
    }
}
