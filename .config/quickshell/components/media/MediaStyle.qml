import QtQuick
import qs.config

// Tema do módulo de mídia. Faça o bind aqui com o seu Config.qml, por exemplo:
//   background: Config.colors.background
QtObject {
    property color background: Config.colors.bg
    property color surface: Qt.lighter(Config.colors.muted, 2)
    property color surfaceHover: Qt.lighter(Config.colors.muted, 4)
    property color foreground: Config.colors.fg
    property color muted: Config.colors.muted
    property color accent: Config.colors.primary

    property real radius: Config.sizes.radius.normal
    property int fontSize: Config.fonts.size.verySmall
    property string fontFamily: Config.fonts.primary

    property string textFamily: fontFamily !== "" ? fontFamily : Qt.application.font.family

    property string iconPlay: "\uf04b"
    property string iconPause: "\uf04c"
    property string iconPrev: "\uf048"
    property string iconNext: "\uf051"
    property string iconSource: "\uf0ec"
    property string iconMusic: "\uf001"
}
