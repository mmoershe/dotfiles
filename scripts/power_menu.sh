#!/bin/bash

confirm() {
    [[ "$(menu "Really $1?" "󰅖 no" "󰄬 yes")" == "yes" ]]
}

power_menu() {
    SCRIPTS_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
    source "$SCRIPTS_DIR/menu.sh"

    local options=(
        "󰌾 lock"
        "󰤄 suspend"
        "󰍃 log out"
        " reboot"
        " reboot to uefi"
        "󰐥 shutdown"
    )

    local choice
    choice=$(menu "Power" "${options[@]}")

    case "$choice" in
    "lock") pidof hyprlock || hyprlock ;;
    "suspend") confirm "$choice" && systemctl suspend ;;
    "log out") confirm "$choice" && hyprctl dispatch 'hl.dsp.exit()' ;;
    "reboot") confirm "$choice" && systemctl reboot ;;
    "reboot to uefi") confirm "$choice" && systemctl reboot --firmware-setup ;;
    "shutdown") confirm "$choice" && systemctl poweroff ;;
    esac
}

if [[ "${BASH_SOURCE[0]}" == "${0}" ]]; then
    power_menu
fi
