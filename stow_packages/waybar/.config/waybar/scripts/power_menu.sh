#!/bin/bash

# Usage: menu <height> <prompt>, entries on stdin.
# - Fixed height instead of --lines: with --lines, wofi sometimes opens only one entry tall.
# - No cache: wofi moves frequently picked entries to the top, which would
#   eventually preselect "Yes" in the confirmation.
# - The x offset keeps the right border on screen.
menu() {
    wofi --dmenu --location top_right --xoffset -10 --width 240 --height "$1" \
        --prompt "$2" --no-custom-entry --cache-file /dev/null
}

SELECTION="$(printf "󰌾 Lock\n󰤄 Suspend\n󰍃 Log out\n Reboot\n Reboot to UEFI\n󰐥 Shutdown" | menu 250 "Select an option")"

confirm_action() {
    local action="$1"
    CONFIRMATION="$(printf "No\nYes" | menu 110 "$action?")"
    [[ "$CONFIRMATION" == *"Yes"* ]]
}

case $SELECTION in
*"󰌾 Lock"*)
    pidof hyprlock || hyprlock
    ;;
*"󰤄 Suspend"*)
    if confirm_action "Suspend"; then
        systemctl suspend
    fi
    ;;
*"󰍃 Log out"*)
    if confirm_action "Log out"; then
        hyprctl dispatch 'hl.dsp.exit()'
    fi
    ;;
*" Reboot"*)
    if confirm_action "Reboot"; then
        systemctl reboot
    fi
    ;;
*" Reboot to UEFI"*)
    if confirm_action "Reboot to UEFI"; then
        systemctl reboot --firmware-setup
    fi
    ;;
*"󰐥 Shutdown"*)
    if confirm_action "Shutdown"; then
        systemctl poweroff
    fi
    ;;
esac
