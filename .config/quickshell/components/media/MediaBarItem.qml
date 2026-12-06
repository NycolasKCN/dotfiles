import QtQuick
import QtQuick.Layouts
import Quickshell.Services.Mpris

RowLayout {
    id: root

    property MprisPlayer player: null
    required property MediaStyle style
    property real maxTextWidth: 360

    spacing: 4

    // Icon
    Text {
        Layout.preferredWidth: root.style.fontSize
        Layout.alignment: Qt.AlignVCenter
        horizontalAlignment: Text.AlignHCenter
        text: root.player && root.player.isPlaying ? root.style.iconPause : root.style.iconPlay
        color: root.style.accent
        font.family: root.style.fontFamily
        font.pointSize: root.style.fontSize
    }

    // Info
    Text {
        Layout.maximumWidth: root.maxTextWidth
        Layout.alignment: Qt.AlignVCenter
        elide: Text.ElideRight
        color: root.style.foreground
        font.family: root.style.textFamily
        font.pointSize: root.style.fontSize
        text: {
            if (!root.player) return "";
            const parts = [root.player.trackArtist, root.player.trackTitle].filter(s => s && s.length > 0);
            return parts.length > 0 ? "- " + parts.join(" - ") : "- " + root.player.identity;
        }
    }
}
