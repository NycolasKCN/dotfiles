import QtQuick
import QtQuick.Layouts
import Quickshell
import qs.config
import qs.utils
import qs.components
import qs.services.controlcenter

Item {
    id: root

    implicitWidth: row.implicitWidth
    implicitHeight: row.implicitHeight

    readonly property string time: {
        Qt.locale().toString(clock.date, "hh:mm");
    }
    readonly property string weekDay: {
        Qt.locale().toString(clock.date, "ddd dd MMM");
    }

    RowLayout {
        id: row
        spacing: Config.sizes.margins.small

        SystemClock {
            id: clock
            precision: SystemClock.Seconds
        }
        Text {
            id: dayText
            Layout.alignment: Qt.AlignCenter
            verticalAlignment: Text.AlignVCenter

            color: Config.colors.primary
            font: Typography.base
            text: root.weekDay
        }

        DotSeparator {
            Layout.alignment: Qt.AlignVCenter
        }

        Text {
            id: hourText
            Layout.alignment: Qt.AlignCenter
            Layout.leftMargin: 1

            color: Config.colors.fg
            font: Typography.base
            text: root.time
        }
    }

    MouseArea {
        anchors.fill: parent
        onClicked: {
            ControlCenterService.toggle_center();
        }
    }
}
