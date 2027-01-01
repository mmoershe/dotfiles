#!/bin/bash

power_profile() {
    local profile
    profile=$(menu "Power profile (now: $(powerprofilesctl get))" "󱓞 performance" "󰗑 balanced" "󰌪 power-saver")

    [[ -n "$profile" ]] && powerprofilesctl set "$profile"
}

settings() {
    SCRIPTS_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
    source "$SCRIPTS_DIR/menu.sh"

    local options=(
        "󰖩 wifi"
        "󰂯 bluetooth"
        "󰕾 audio"
        "󰍹 monitors"
        "󰓅 power profile"
    )

    local choice
    choice=$(menu "Settings" "${options[@]}")

    case "$choice" in
    "wifi") kitty --detach nmtui ;;
    "bluetooth") blueman-manager & ;;
    "audio") pavucontrol & ;;
    "monitors") nwg-displays & ;;
    "power profile") power_profile ;;
    esac
}

if [[ "${BASH_SOURCE[0]}" == "${0}" ]]; then
    settings
fi
