import QtQuick

Rectangle {
    id: fade

    // Cor sólida para a qual o fade termina (normalmente a cor do fundo)
    property color fadeColor: "black"
    // Lado em que o fade fica ancorado: Qt.TopEdge ou Qt.BottomEdge
    property int edge: Qt.BottomEdge
    // Controla a aparição; o Behavior fica aqui dentro
    property bool active: true

    // Evita repetir Qt.rgba(...) em todo uso
    readonly property color transparentColor: Qt.rgba(fadeColor.r, fadeColor.g, fadeColor.b, 0)

    anchors {
        left: parent.left
        right: parent.right
        top: edge === Qt.TopEdge ? parent.top : undefined
        bottom: edge === Qt.BottomEdge ? parent.bottom : undefined
    }

    height: 24
    visible: opacity > 0
    opacity: active ? 1 : 0
    // Qt.color sobrescreve o `color` do Rectangle, então usamos gradient
    Behavior on opacity { NumberAnimation { duration: 200 } }

    gradient: Gradient {
        // Para o topo, o gradiente é invertido (sólido em cima, transparente embaixo)
        GradientStop {
            position: 0.0
            color: fade.edge === Qt.BottomEdge ? fade.transparentColor : fade.fadeColor
        }
        GradientStop {
            position: 1.0
            color: fade.edge === Qt.BottomEdge ? fade.fadeColor : fade.transparentColor
        }
    }
}
