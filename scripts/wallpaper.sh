#!/bin/bash

wallpaper() {
    SCRIPTS_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
    WALLPAPER_DIR=~/Pictures/wallpapers
    source "$SCRIPTS_DIR/menu.sh"

    # Every file in the wallpaper directory is a menu entry
    local wallpapers=("$WALLPAPER_DIR"/*)

    local choice
    choice=$(menu "Wallpaper" "${wallpapers[@]/#*\//󰸉 }")
    [[ -z "$choice" ]] && return

    # autostart.lua sets the linked wallpaper on the next login
    awww img --transition-type any --transition-duration 1.5 --transition-fps 60 "$WALLPAPER_DIR/$choice" &&
        ln -sf "$WALLPAPER_DIR/$choice" ~/.local/state/wallpaper
}

if [[ "${BASH_SOURCE[0]}" == "${0}" ]]; then
    wallpaper
fi
