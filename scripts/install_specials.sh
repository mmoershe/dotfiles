#!/bin/bash

special_install() {
    SCRIPTS_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
    SPECIAL_INSTALL_DIR="$SCRIPTS_DIR/special_installs"
    source "$SCRIPTS_DIR/menu.sh"

    local options=(
        "󰡨 install docker"
        " install nvim config"
        "󰌆 setup ssh"
        "󰏘 apply theme"
    )

    local choice
    choice=$(menu "Choose a special install" "${options[@]}")

    case "$choice" in
    "install docker") run_in_terminal "$SPECIAL_INSTALL_DIR/install_docker.sh" ;;
    "install nvim config") run_in_terminal "$SPECIAL_INSTALL_DIR/install_nvim_config.sh" ;;
    "setup ssh") run_in_terminal "$SPECIAL_INSTALL_DIR/setup_ssh.sh" ;;
    "apply theme") run_in_terminal "$SPECIAL_INSTALL_DIR/apply_theme.sh" ;;
    esac
}

if [[ "${BASH_SOURCE[0]}" == "${0}" ]]; then
    special_install
fi
