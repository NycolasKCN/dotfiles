import QtQuick
import qs.config

Rectangle {
    implicitHeight: 200
    color: Config.colors.bg
    radius: Config.sizes.radius.big

    border {
        color: Qt.lighter(Config.colors.bg, 3)
        width: 0.5
    }
}
