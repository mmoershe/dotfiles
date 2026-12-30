#!/bin/bash

# Usage: menu <prompt>, entries on stdin.
# Position and size come from the power_menu theme in the walker stow package.
menu() {
    walker --dmenu --theme power_menu --placeholder "$1" --hideqa
}

SELECTION="$(printf "󰌾 Lock\n󰤄 Suspend\n󰍃 Log out\n Reboot\n Reboot to UEFI\n󰐥 Shutdown" | menu "Select an option")"

confirm_action() {
    local action="$1"
    CONFIRMATION="$(printf "No\nYes" | menu "$action?")"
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
