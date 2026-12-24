#!/usr/bin/env bash

OUT_DIR="${1:-$HOME/Images/Screenshots}"
mkdir -p "$OUT_DIR"
FILE="$OUT_DIR/$(date +'%Y-%m-%d_%H-%M-%S').png"

# Captura a região de forma silenciosa (-s) e salva no arquivo especificado
hyprshot -z -s -m region -o "$OUT_DIR" -f "$(basename "$FILE")"

sleep 0.2

# Sai se a captura foi cancelada (ESC)
[ -f "$FILE" ] || exit 0

# Dispara a notificação com o botão customizado e aguarda o clique
ACTION=$(notify-send "Screenshot saved" "Image saved in: <i>$(basename "$FILE")</i>" \
    -a "Hyprshot" \
    -i "$FILE" \
    --action="open=Open image"\
    --action="files=Open in Files")

case "$ACTION" in
    open)
        xdg-open "$FILE" >/dev/null 2>&1 &
        ;;
    files)
        if command -v nautilus >/dev/null 2>&1; then
            nautilus --select "$FILE" >/dev/null 2>&1 &
        else
            xdg-open "$OUT_DIR" >/dev/null 2>&1 &
        fi
        ;;
esac
