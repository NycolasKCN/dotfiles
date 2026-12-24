import QtQuick
import qs.config
import qs.utils

Rectangle {
    id: root

    required property date day
    property bool inMonth: true
    property bool isToday: false
    property bool isSelected: false
    property bool isMarked: false

    readonly property bool isWeekend: day.getDay() === 0 || day.getDay() === 6
    readonly property color textColor: isToday ? Config.colors.bg : Config.colors.fg

    signal clicked

    implicitHeight: 36
    radius: Config.sizes.radius.normal
    color: {
        if (isToday)
            return Config.colors.primary;
        if (mouse.containsMouse)
            return Qt.alpha(Config.colors.fg, 0.12);
        return Qt.alpha(Config.colors.fg, isWeekend ? 0.06 : 0);
    }
    border.width: isSelected ? Config.sizes.border : 0
    border.color: Config.colors.primary

    Text {
        anchors.centerIn: parent
        text: root.day.getDate()
        color: root.textColor
        opacity: root.inMonth ? 1 : 0.3
        font: Typography.body
        // font.family: Config.fonts.primary
        // font.pointSize: Config.fonts.size.normal
    }

    Rectangle {
        visible: root.isMarked
        anchors.horizontalCenter: parent.horizontalCenter
        anchors.bottom: parent.bottom
        anchors.bottomMargin: Config.sizes.margins.small
        width: 18
        height: 2
        radius: 1
        color: root.textColor
        opacity: root.inMonth ? 1 : 0.3
    }

    MouseArea {
        id: mouse
        anchors.fill: parent
        hoverEnabled: true
        onClicked: root.clicked()
    }
}
