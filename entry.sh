#!/bin/bash

BASE_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SCRIPTS_DIR="$BASE_DIR/scripts"

source "$SCRIPTS_DIR/menu.sh"
source "$SCRIPTS_DIR/install_specials.sh"
source "$SCRIPTS_DIR/wallpaper.sh"
source "$SCRIPTS_DIR/settings.sh"
source "$SCRIPTS_DIR/power_menu.sh"

options=(
    "󰚰 update"
    "󰖷 maintenance"
    "󰏔 install packages"
    "󰌹 stow packages"
    "󰓎 special install"
    "󰸉 wallpaper"
    "󰒓 settings"
    "󰐥 power"
)

choice=$(menu "What would you like to do?" "${options[@]}")

case "$choice" in
"update") run_in_terminal "$SCRIPTS_DIR/update.sh" ;;
"maintenance") run_in_terminal "$SCRIPTS_DIR/maintenance.sh" ;;
"install packages") run_in_terminal "$SCRIPTS_DIR/install_packages.sh" ;;
"stow packages") run_in_terminal "$SCRIPTS_DIR/stow_packages.sh" ;;
"special install") special_install ;;
"wallpaper") wallpaper ;;
"settings") settings ;;
"power") power_menu ;;
esac
