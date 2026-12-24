pragma Singleton

import QtQuick
import qs.config

QtObject {
    id: root

    readonly property font base: Qt.font({
        family: Config.fonts.primary,
        pixelSize: Config.fonts.size.normal,
        weight: Config.fonts.weight.medium
    })
    
    readonly property font body: Qt.font({
        family: Config.fonts.primary,
        pixelSize: Config.fonts.size.normal,
        weight: Config.fonts.weight.medium
    })

    readonly property font bodyLowerCase: Qt.font({
        family: Config.fonts.primary,
        pixelSize: Config.fonts.size.small,
        weight: Config.fonts.weight.medium,
        capitalization: Font.AllLowerCase
    })

    readonly property font bodyCaptilized: Qt.font({
        family: Config.fonts.primary,
        pixelSize: Config.fonts.size.small,
        weight: Config.fonts.weight.medium,
        capitalization: Font.Capitalize
    })

    readonly property font bodyLarge: Qt.font({
        family: Config.fonts.primary,
        pixelSize: Config.fonts.size.normal,
        weight: Config.fonts.weight.medium
    })

    readonly property font title: Qt.font({
        family: Config.fonts.primary,
        pixelSize: Config.fonts.size.title,
        bold: true
    })

    readonly property font bar: Qt.font({
        family: Config.fonts.primary,
        pixelSize: Config.fonts.size.normal,
        bold: false
    })

    readonly property font caption: Qt.font({
        family: Config.fonts.primary,
        pixelSize: Config.fonts.size.tiny,
        weight: Config.fonts.weight.medium
    })

    readonly property FontMetrics bodyMetrics: FontMetrics {
        font: root.body
    }
}
