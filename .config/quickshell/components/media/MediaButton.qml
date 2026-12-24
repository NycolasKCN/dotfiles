import QtQuick

// Botão quadrado com um glyph.
Rectangle {
    id: root

    required property MediaStyle style
    property string glyph: ""
    property bool highlighted: false
    signal clicked()

    implicitWidth: 28
    implicitHeight: 28
    radius: style.radius
    color: area.containsMouse && root.enabled ? style.surfaceHover : style.surface
    opacity: enabled ? 1 : 0.4

    Text {
        anchors.centerIn: parent
        text: root.glyph
        color: root.highlighted ? root.style.accent : root.style.foreground
        font.family: root.style.fontFamily
        font.pixelSize: root.style.fontSize
    }

    MouseArea {
        id: area
        anchors.fill: parent
        hoverEnabled: true
        cursorShape: Qt.PointingHandCursor
        onClicked: root.clicked()
    }
}
