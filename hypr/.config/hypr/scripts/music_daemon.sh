#!/bin/bash

ART_PATH="/tmp/hyprlock_cover.jpg"
TITLE_PATH="/tmp/hyprlock_title.txt"
STATUS_PATH="/tmp/hyprlock_status.txt"
LAST_SONG=""
MAX_LEN=52

echo " " > "$TITLE_PATH"
echo "▶" > "$STATUS_PATH"

while true; do
    player=""
    for p in $(playerctl -l 2>/dev/null); do
        t=$(playerctl -p "$p" metadata title 2>/dev/null)
        [[ "$t" == *"arch.mp4"* ]] && continue
        if [ "$(playerctl -p "$p" status 2>/dev/null)" = "Playing" ]; then
            player="$p"
            break
        fi
        [ -z "$player" ] && player="$p"
    done

    if [ -z "$player" ]; then
        echo " " > "$TITLE_PATH"
        echo "▶" > "$STATUS_PATH"
        rm -f "$ART_PATH"
        LAST_SONG=""
        sleep 2
        continue
    fi

    status=$(playerctl -p "$player" status 2>/dev/null)
    if [ "$status" = "Playing" ]; then
        echo "⏸" > "$STATUS_PATH"
    else
        echo "▶" > "$STATUS_PATH"
    fi

    title=$(playerctl -p "$player" metadata title 2>/dev/null)
    artist=$(playerctl -p "$player" metadata artist 2>/dev/null)

    if [[ "$title" == *"arch.mp4"* ]] || [ -z "$title" ]; then
        echo " " > "$TITLE_PATH"
        rm -f "$ART_PATH"
        LAST_SONG=""
        sleep 2
        continue
    fi

    if [ -n "$artist" ]; then
        full_text="$title ~ $artist"
    else
        full_text="$title"
    fi

    # Tambahkan "..." jika panjang teks melebihi MAX_LEN
    if [ ${#full_text} -gt $MAX_LEN ]; then
        echo "${full_text:0:$MAX_LEN}..." > "$TITLE_PATH"
    else
        echo "$full_text" > "$TITLE_PATH"
    fi

    if [ "$full_text" != "$LAST_SONG" ]; then
        LAST_SONG="$full_text"
        rm -f "$ART_PATH"
        ~/.config/hypr/scripts/album_art.sh
    fi

    sleep 1.5
done
