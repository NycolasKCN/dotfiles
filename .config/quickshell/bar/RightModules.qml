import QtQuick
import QtQuick.Layouts
import qs.config
import qs.components
import qs.bar.modules
import qs.components.pipewire

RowLayout {
    spacing: Config.sizes.margins.large
    layoutDirection: Qt.RightToLeft

    ClockModule {
        Layout.alignment: Qt.AlignVCenter
    }

    NotificationModule {
        Layout.alignment: Qt.AlignCenter
        Layout.leftMargin: -2
        Layout.rightMargin: -2
    }

    LineSeparator {
        Layout.alignment: Qt.AlignVCenter
    }

    AudioSink {
        Layout.alignment: Qt.AlignVCenter
    }

    AudioSource {
        Layout.alignment: Qt.AlignVCenter
    }

    TrayModule {
        Layout.alignment: Qt.AlignVCenter
    }
}
