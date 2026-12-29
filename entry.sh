#!/bin/bash

BASE_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SCRIPTS_DIR="$BASE_DIR/scripts"

options=(
    "update"
    "maintenance"
    "install packages"
    "stow packages"
    "special install"
)

choice=$(gum choose --header="What would you like to do?" "${options[@]}")

[[ -z "$choice" ]] && {
    echo "No selection made. Exiting."
    exit 0
}

if [[ $choice == "update" ]]; then
    source "$SCRIPTS_DIR/update.sh"
    update
fi

if [[ $choice == "maintenance" ]]; then
    source "$SCRIPTS_DIR/maintenance.sh"
    maintenance
fi

if [[ $choice == "install packages" ]]; then
    source "$SCRIPTS_DIR/install_packages.sh"
    install_packages
fi

if [[ $choice == "stow packages" ]]; then
    source "$SCRIPTS_DIR/stow_packages.sh"
    stow_packages
fi

if [[ $choice == "special install" ]]; then
    source "$SCRIPTS_DIR/install_specials.sh"
    special_install
fi
