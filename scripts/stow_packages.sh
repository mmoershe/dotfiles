#!/bin/bash

stow_packages() {
    SCRIPTS_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
    STOW_DIR="$SCRIPTS_DIR/../stow_packages"

    # Every directory in stow_packages/ is a menu entry
    local packages=("$STOW_DIR"/*/)
    packages=("${packages[@]%/}")
    packages=("${packages[@]##*/}")

    local choices
    choices=$(gum choose --no-limit --selected="*" --height=15 --header="Which dotfiles?" "${packages[@]}")

    [[ -z "$choices" ]] && {
        echo "No dotfiles selected."
        return
    }
    mapfile -t packages <<<"$choices"

    # A fresh install ships a regular ~/.bashrc, which stow refuses to replace.
    # Once stowed it is a symlink, so this only triggers on the first run.
    if [[ " ${packages[*]} " == *" bash "* && -f ~/.bashrc && ! -L ~/.bashrc ]]; then
        echo "Moving existing ~/.bashrc to ~/.bashrc.bak"
        mv ~/.bashrc ~/.bashrc.bak
    fi

    # If this directory exists, stow links the files in it instead of the whole directory.
    # That keeps wallpapers added by hand out of the repo
    mkdir -p ~/Pictures/wallpapers

    stow --verbose --dir "$STOW_DIR" --target ~ "${packages[@]}" && echo "Stowed: ${packages[*]}"
}

if [[ "${BASH_SOURCE[0]}" == "${0}" ]]; then
    stow_packages
fi
