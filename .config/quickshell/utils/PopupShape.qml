import QtQuick
import QtQuick.Shapes

// Forma do popup: "pendura" na barra com curvas côncavas (flare) no topo
// e cantos convexos arredondados embaixo, como no layout.
//
//   ━━━━━━━━━━━━━━━━━━━━━━━━   <- barra
//     ╲                  ╱
//      │                │
//      ╰────────────────╯
//
// A largura total inclui os dois flares; o "corpo" fica entre x = flare e width - flare.
Shape {
    id: root

    property color color: "#080808"
    property real flare: 18   // raio da curva côncava junto à barra
    property real radius: 18  // raio dos cantos inferiores

    preferredRendererType: Shape.CurveRenderer

    ShapePath {
        fillColor: root.color
        strokeWidth: -1

        startX: 0
        startY: 0

        // topo (encostado na barra)
        PathLine { x: root.width; y: 0 }

        // flare direito (côncavo)
        PathArc {
            x: root.width - root.flare; y: root.flare
            radiusX: root.flare; radiusY: root.flare
            direction: PathArc.Counterclockwise
        }

        // lado direito
        PathLine { x: root.width - root.flare; y: root.height - root.radius }

        // canto inferior direito
        PathArc {
            x: root.width - root.flare - root.radius; y: root.height
            radiusX: root.radius; radiusY: root.radius
            direction: PathArc.Clockwise
        }

        // base
        PathLine { x: root.flare + root.radius; y: root.height }

        // canto inferior esquerdo
        PathArc {
            x: root.flare; y: root.height - root.radius
            radiusX: root.radius; radiusY: root.radius
            direction: PathArc.Clockwise
        }

        // lado esquerdo
        PathLine { x: root.flare; y: root.flare }

        // flare esquerdo (côncavo)
        PathArc {
            x: 0; y: 0
            radiusX: root.flare; radiusY: root.flare
            direction: PathArc.Counterclockwise
        }
    }
}
