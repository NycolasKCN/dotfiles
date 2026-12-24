import QtQuick
import QtQuick.Layouts
import qs.config
import qs.utils

RowLayout {
    spacing: Config.sizes.margins.small
    uniformCellSizes: true

    Repeater {
        model: ["Dom", "Seg", "Ter", "Qua", "Qui", "Sex", "Sáb"]

        Text {
            required property string modelData
            required property int index

            Layout.fillWidth: true
            horizontalAlignment: Text.AlignHCenter
            text: modelData
            color: index === 0 ? Config.colors.fg : Config.colors.muted
            font: Typography.body
            // font.family: Config.fonts.primary
            // font.pointSize: Config.fonts.size.small
        }
    }
}
