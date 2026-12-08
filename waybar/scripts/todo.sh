#!/bin/bash
set -eu

script_dir=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
case "${1:-local}" in
    local) unset WAYBAR_TODO_CLOUD; title=TODO ;;
    cloud) export WAYBAR_TODO_CLOUD=1; title=TODO-cloud ;;
    *) echo 'Usage: todo.sh [local|cloud]' >&2; exit 2 ;;
esac
# Toggle the requested list off, or close the other list before switching.
prefix='^kitty --class waybar-todo --name waybar-todo --title '
if pkill -u "$UID" -f "${prefix}${title}( |$)"; then exit 0; else [ "$?" -eq 1 ]; fi
pkill -u "$UID" -f "${prefix}TODO(-cloud)?( |$)" || [ "$?" -eq 1 ]
# Wait for shutdown, then hold the lock without passing it to clipboard/editor children.
exec flock --wait 5 --close "${XDG_RUNTIME_DIR:?}/waybar-todo.lock" \
    kitty --class waybar-todo --name waybar-todo --title "$title" \
    -e nu --no-config-file "$script_dir/todo.nu" ui
