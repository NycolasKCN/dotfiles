import QtQuick
import QtQuick.Layouts
import Quickshell.Services.Mpris
import qs.utils

PopupWrapper {
    id: root

    required property MediaStyle style

    // player escolhido manualmente
    property MprisPlayer selected: null

    property list<string> ignoredDbus: [""]
    readonly property var players: Mpris.players.values
    readonly property MprisPlayer player: {
        players.forEach((p) => console.log(p.dbusName, p.desktopEntry))
        if (selected && players.indexOf(selected) !== -1) return selected;
        return players.find(p => p.isPlaying) ?? players[0] ?? null;
    }

    function nextSource() {
        if (players.length < 2) return;
        const i = players.indexOf(player);
        selected = players[(i + 1) % players.length];
    }

    visible: player !== null
    // popupColor: style.background
    Layout.fillHeight: true

    // popupContent: MediaPopupContent {
    //     style: root.style
    //     player: root.player
    //     sourceCount: root.players.length
    //     onNextSource: root.nextSource()
    // }

    popupContent: Rectangle {
        width: 600
        height: 600
        color: "#AAAAAA"
    }


    MediaBarItem {
        anchors.centerIn: parent
        player: root.player
        style: root.style
    }
}
