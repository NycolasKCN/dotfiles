import QtQuick
import qs.config
import qs.components.calendar

Rectangle {
    implicitHeight: calendar.implicitHeight + Config.sizes.margins.big * 2
    color: Config.colors.bg
    radius: Config.sizes.radius.big

    border {
        color: Qt.lighter(Config.colors.bg, 3)
        width: 0.5
    }

    Calendar {
        id: calendar
        anchors.fill: parent
        anchors.margins: Config.sizes.margins.big
    }
}
