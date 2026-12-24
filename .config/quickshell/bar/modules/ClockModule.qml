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
        spacing: Config.sizes.margins.normal

        SystemClock {
            id: clock
            precision: SystemClock.Seconds
        }
        Text {
            id: dayText
            Layout.alignment: Qt.AlignCenter
            verticalAlignment: Text.AlignVCenter

            text: root.weekDay
            color: Config.colors.fg
            font{ 
                family: Typography.bar.family;
                pixelSize: Typography.bar.pixelSize;
                bold: Typography.bar.bold
                capitalization: Font.Capitalize
            }
        }

        DotSeparator {
            Layout.alignment: Qt.AlignCenter
            Layout.bottomMargin: -1
            Layout.leftMargin: -1
        }

        Text {
            id: hourText
            Layout.alignment: Qt.AlignCenter
            Layout.bottomMargin: -1

            color: Config.colors.fg
            font{ 
                family: Typography.bar.family;
                pixelSize: Typography.bar.pixelSize + 2;
                bold: Typography.bar.bold
                capitalization: Font.Capitalize
            }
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
