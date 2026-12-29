#!/bin/bash

update() {
    # Updates both the official repo and the AUR packages
    yay -Syu --noconfirm
}

if [[ "${BASH_SOURCE[0]}" == "${0}" ]]; then
    update
fi
