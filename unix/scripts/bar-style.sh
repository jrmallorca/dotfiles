#!/bin/bash

# Starts Waybar in one of the styles in ~/.config/waybar/styles, and remembers
# the choice. Notifications (swaync) follow the bar, if they have a style with
# the same name in ~/.config/swaync/styles.
#
#   bar-style.sh           start or restart the bar in the current style
#   bar-style.sh <style>   switch to that style, e.g. islands
#   bar-style.sh next      switch to the next style
#   bar-style.sh toggle    hide or show the bar

STYLES="$HOME/.config/waybar/styles"
SWAYNC="$HOME/.config/swaync"
STATE="${XDG_STATE_HOME:-$HOME/.local/state}/bar-style"

CURRENT=$(cat "$STATE" 2>/dev/null)
[ -n "$CURRENT" ] && [ -d "$STYLES/$CURRENT" ] || CURRENT=islands

case "$1" in
"") ;;
toggle)
    pkill -x waybar && exit
    ;;
next)
    NAMES=("$STYLES"/*/)
    NAMES=("${NAMES[@]%/}")
    NAMES=("${NAMES[@]##*/}")
    for i in "${!NAMES[@]}"; do
        if [ "${NAMES[i]}" = "$CURRENT" ]; then
            CURRENT=${NAMES[(i + 1) % ${#NAMES[@]}]}
            break
        fi
    done
    ;;
*)
    if [ ! -d "$STYLES/$1" ]; then
        echo "No bar style called '$1'. Styles:" >&2
        ls "$STYLES" >&2
        exit 1
    fi
    CURRENT=$1
    ;;
esac

mkdir -p "$(dirname "$STATE")"
echo "$CURRENT" >"$STATE"

if [ -f "$SWAYNC/styles/$CURRENT.css" ]; then
    echo "@import url(\"styles/$CURRENT.css\");" >"$SWAYNC/style.css"
    # Without the check, swaync-client would start swaync
    pgrep -x swaync >/dev/null && swaync-client --reload-css --skip-wait >/dev/null
fi

# Wait for the old bar to close before starting the new one
pkill -x waybar
for _ in {1..20}; do
    pgrep -x waybar >/dev/null || break
    sleep 0.1
done

setsid -f waybar -c "$STYLES/$CURRENT/config.jsonc" -s "$STYLES/$CURRENT/style.css" >/dev/null 2>&1
