#!/bin/sh

window=$(niri msg --json pick-window) || exit 1
id=$(printf '%s\n' "$window" | jq -r '.id | numbers') || exit 1
# Niri returns null when Esc is pressed or no window is picked.
[ -n "$id" ] || exit 0

exec niri msg action close-window --id "$id"
