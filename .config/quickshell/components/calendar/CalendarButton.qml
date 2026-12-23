import QtQuick
import qs.config

Rectangle {
    id: root

    property alias text: label.text

    signal clicked

    implicitWidth: 28
    implicitHeight: 28
    radius: Config.sizes.radius.normal
    color: mouse.containsMouse ? Qt.alpha(Config.colors.fg, 0.12) : "transparent"

    Text {
        id: label
        anchors.centerIn: parent
        color: Config.colors.fg
        font.family: Config.fonts.primary
        font.pointSize: Config.fonts.size.big
    }

    MouseArea {
        id: mouse
        anchors.fill: parent
        hoverEnabled: true
        cursorShape: Qt.PointingHandCursor
        onClicked: root.clicked()
    }
}
