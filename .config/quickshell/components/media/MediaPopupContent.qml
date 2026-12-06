import QtQuick
import QtQuick.Layouts
import Quickshell.Widgets
import Quickshell.Services.Mpris

// Conteúdo do popup (layout da imagem do popup):
//
//   [ Capa ]      [ Trocar source          ]
//                 [ Informação do player   ]
//   [ Controles ] [ tempo da música        ]
GridLayout {
    id: root

    required property MediaStyle style

    property MprisPlayer player: null
    property int sourceCount: 1
    property real coverSize: 112     // capa quadrada; a coluna de controles usa a mesma largura
    property real infoWidth: 240     // largura da coluna da direita (fixa, não varia com o título)

    signal nextSource()

    columns: 2
    columnSpacing: 12
    rowSpacing: 10

    // ---------- helpers ----------
    function formatTime(seconds) {
        if (!isFinite(seconds) || seconds < 0) return "0:00";
        const s = Math.floor(seconds);
        const m = Math.floor(s / 60);
        const h = Math.floor(m / 60);
        const ss = String(s % 60).padStart(2, "0");
        return h > 0 ? `${h}:${String(m % 60).padStart(2, "0")}:${ss}` : `${m}:${ss}`;
    }

    readonly property bool canSeek: player !== null && player.canSeek
                                    && player.positionSupported && player.length > 0

    // -1 = sem arraste; 0..1 = posição escolhida enquanto o mouse está pressionado
    property real _seekRatio: -1

    readonly property real progress: {
        if (_seekRatio >= 0) return _seekRatio;
        if (!player || player.length <= 0) return 0;
        return Math.max(0, Math.min(1, player.position / player.length));
    }
    readonly property real shownPosition: _seekRatio >= 0 && player
                                          ? _seekRatio * player.length
                                          : (player ? player.position : 0)

    // Atualiza a posição enquanto estiver tocando (o MPRIS não emite isso sozinho)
    Timer {
        interval: 1000
        repeat: true
        running: root.player !== null && root.player.isPlaying && root.visible
        onTriggered: root.player.positionChanged()
    }

    // mede a largura dos rótulos de tempo p/ a barra de progresso não ficar tremendo
    TextMetrics {
        id: timeMetrics
        font.family: root.style.textFamily
        font.pixelSize: root.style.fontSize - 1
        text: root.player && root.player.length >= 3600 ? "0:00:00" : "00:00"
    }

    // ---------- Capa ----------
    ClippingRectangle {   // recorta a imagem nos cantos arredondados
        Layout.preferredWidth: root.coverSize
        Layout.preferredHeight: root.coverSize
        radius: root.style.radius
        color: root.style.surface

        Image {
            id: cover
            anchors.fill: parent
            source: root.player ? root.player.trackArtUrl : ""
            fillMode: Image.PreserveAspectCrop
            asynchronous: true
            visible: status === Image.Ready
        }

        Text {
            anchors.centerIn: parent
            visible: cover.status !== Image.Ready
            text: root.style.iconMusic
            color: root.style.muted
            font.family: root.style.fontFamily
            font.pixelSize: 32
        }
    }

    // ---------- Trocar source + informação ----------
    ColumnLayout {
        Layout.fillWidth: true
        Layout.preferredWidth: root.infoWidth   // sem isso a coluna colapsava (largura implícita = 0)
        Layout.fillHeight: true
        spacing: 8

        // Trocar source
        Rectangle {
            Layout.fillWidth: true
            Layout.preferredHeight: 28
            radius: root.style.radius
            color: sourceMouse.containsMouse && sourceMouse.enabled ? root.style.surfaceHover : root.style.surface

            RowLayout {
                anchors.fill: parent
                anchors.leftMargin: 10
                anchors.rightMargin: 10
                spacing: 8

                Text {
                    text: root.style.iconSource
                    color: root.style.accent
                    font.family: root.style.fontFamily
                    font.pixelSize: root.style.fontSize
                }
                Text {
                    Layout.fillWidth: true
                    elide: Text.ElideRight
                    text: root.player ? root.player.identity : ""
                    color: root.style.foreground
                    font.family: root.style.textFamily
                    font.pixelSize: root.style.fontSize
                }
                Text {
                    visible: root.sourceCount > 1
                    text: root.sourceCount + " fontes"
                    color: root.style.muted
                    font.family: root.style.textFamily
                    font.pixelSize: root.style.fontSize - 2
                }
            }

            MouseArea {
                id: sourceMouse
                anchors.fill: parent
                hoverEnabled: true
                enabled: root.sourceCount > 1
                cursorShape: enabled ? Qt.PointingHandCursor : Qt.ArrowCursor
                onClicked: root.nextSource()
            }
        }

        // Informação do player
        Rectangle {
            Layout.fillWidth: true
            Layout.fillHeight: true
            Layout.minimumHeight: 60
            radius: root.style.radius
            color: root.style.surface

            ColumnLayout {
                anchors.fill: parent
                anchors.margins: 10
                spacing: 2

                Text {
                    Layout.fillWidth: true
                    elide: Text.ElideRight
                    text: root.player ? root.player.trackTitle : ""
                    color: root.style.foreground
                    font.family: root.style.textFamily
                    font.pixelSize: root.style.fontSize
                    font.bold: true
                }
                Text {
                    Layout.fillWidth: true
                    elide: Text.ElideRight
                    text: root.player ? root.player.trackArtist : ""
                    color: root.style.muted
                    font.family: root.style.textFamily
                    font.pixelSize: root.style.fontSize - 1
                }
                Text {
                    Layout.fillWidth: true
                    elide: Text.ElideRight
                    visible: text.length > 0
                    text: root.player ? root.player.trackAlbum : ""
                    color: root.style.muted
                    font.family: root.style.textFamily
                    font.pixelSize: root.style.fontSize - 1
                }
                Item { Layout.fillHeight: true }
            }
        }
    }

    // ---------- Controles ----------
    RowLayout {
        Layout.fillWidth: true
        Layout.preferredWidth: root.coverSize
        Layout.alignment: Qt.AlignVCenter
        spacing: 8

        MediaButton {
            Layout.fillWidth: true
            style: root.style
            glyph: root.style.iconPrev
            enabled: root.player !== null && root.player.canGoPrevious
            onClicked: root.player.previous()
        }
        MediaButton {
            Layout.fillWidth: true
            style: root.style
            highlighted: true
            glyph: root.player && root.player.isPlaying ? root.style.iconPause : root.style.iconPlay
            enabled: root.player !== null && root.player.canTogglePlaying
            onClicked: root.player.togglePlaying()
        }
        MediaButton {
            Layout.fillWidth: true
            style: root.style
            glyph: root.style.iconNext
            enabled: root.player !== null && root.player.canGoNext
            onClicked: root.player.next()
        }
    }

    // ---------- Tempo da música ----------
    RowLayout {
        Layout.fillWidth: true
        Layout.alignment: Qt.AlignVCenter
        spacing: 8

        Text {
            Layout.preferredWidth: timeMetrics.width
            horizontalAlignment: Text.AlignRight
            text: root.formatTime(root.shownPosition)
            color: root.style.muted
            font.family: root.style.textFamily
            font.pixelSize: root.style.fontSize - 1
        }

        Rectangle {
            id: track
            Layout.fillWidth: true
            Layout.preferredHeight: 6
            radius: 3
            color: root.style.surface

            Rectangle {
                width: parent.width * root.progress
                height: parent.height
                radius: parent.radius
                color: root.style.accent
            }

            // clique ou arraste para dar seek (aplica ao soltar)
            MouseArea {
                id: seekArea
                anchors.fill: parent
                anchors.topMargin: -8
                anchors.bottomMargin: -8
                enabled: root.canSeek
                cursorShape: enabled ? Qt.PointingHandCursor : Qt.ArrowCursor

                function ratioAt(x) { return Math.max(0, Math.min(1, x / width)); }

                onPressed: mouse => root._seekRatio = ratioAt(mouse.x)
                onPositionChanged: mouse => { if (pressed) root._seekRatio = ratioAt(mouse.x); }
                onReleased: mouse => {
                    if (root.canSeek) root.player.position = ratioAt(mouse.x) * root.player.length;
                    root._seekRatio = -1;
                }
                onCanceled: root._seekRatio = -1
            }
        }

        Text {
            Layout.preferredWidth: timeMetrics.width
            text: root.formatTime(root.player ? root.player.length : 0)
            color: root.style.muted
            font.family: root.style.textFamily
            font.pixelSize: root.style.fontSize - 1
        }
    }
}
