#!/bin/bash

# Used by Plasma and by Qt apps in Hyprland.
# List the installed themes with `plasma-apply-lookandfeel --list`
GLOBAL_THEME="com.endeavouros.breezedarkeos.desktop"

apply_theme() {
    plasma-apply-lookandfeel --apply "$GLOBAL_THEME" && echo "Applied: $GLOBAL_THEME"
}

if [[ "${BASH_SOURCE[0]}" == "${0}" ]]; then
    apply_theme
fi
