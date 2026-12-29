#!/bin/bash

install_packages() {
    SCRIPTS_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
    PACKAGES_DIR="$SCRIPTS_DIR/../packages"

    # Every packages/*.txt file is a menu entry
    local lists=("$PACKAGES_DIR"/*.txt)
    lists=("${lists[@]##*/}")
    lists=("${lists[@]%.txt}")

    local choices
    choices=$(gum choose --no-limit --selected="core,desktop,hyprland,kde" --header="Which packages?" "${lists[@]}")

    [[ -z "$choices" ]] && {
        echo "No packages selected."
        return
    }

    # One yay call per list: a single unknown package makes yay abort the whole call
    local list packages
    for list in $choices; do
        echo "Installing $list packages..."
        # Skip comments and empty lines
        mapfile -t packages < <(grep -vE '^\s*(#|$)' "$PACKAGES_DIR/$list.txt")
        yay -S --needed --noconfirm "${packages[@]}" || echo "Warning: installing $list packages failed"
    done
}

if [[ "${BASH_SOURCE[0]}" == "${0}" ]]; then
    install_packages
fi
