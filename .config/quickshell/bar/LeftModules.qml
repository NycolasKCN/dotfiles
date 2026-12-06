import QtQuick
import QtQuick.Layouts
import qs.config
import qs.components
import qs.bar.modules

RowLayout {
    spacing: Config.sizes.margins.normal
    layoutDirection: Qt.LeftToRight

    WorkspacesModule {}

    LineSeparator {
        Layout.alignment: Qt.AlignVCenter
        visible: appName.visible
    }

    FocusedAppModule {
        id: appName

        Layout.alignment: Qt.AlignVCenter
        Layout.maximumWidth: 160
        Layout.leftMargin: Config.sizes.margins.small
    }
}
