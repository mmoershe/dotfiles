# Dotfiles

![ascii logo image](./assets/my_arch_linux_setup_ascii_image.png)

## Context

I've been distro-hopping ever since I started using Linux. I experimented with different distributions, desktop environments, window managers, and increasingly elaborate ways of ricing and managing my system (usually after deciding that I had finally found the perfect setup).
Over time, I settled into a workflow centered around Neovim, the terminal, and keyboard-driven tools. I also became somewhat obsessed with declarative dotfiles management and making my systems reproducible. Yes, I tried NixOS, too.
These experiments taught me what I'm actually looking for in a computer, what's practical, and what isn't for me. This repository contains my current setup, preserved and shared for future reference. It will probably change again, or may have changed already.
Every machine has both Hyprland and KDE Plasma installed. I mostly use Hyprland on laptops and KDE Plasma on desktops, with Plasma always there as a backup.

## Setup

### Quickstart

1. Install [EndeavourOS](https://endeavouros.com/download/) with the KDE Plasma desktop
2. Complete the **After install tasks** in `eos-welcome`
3. Run the setup command:

```bash
sudo pacman -Syu && sudo pacman -S --needed git && { [ -d ~/dotfiles ] || git clone https://github.com/mmoershe/dotfiles ~/dotfiles; } && bash ~/dotfiles/scripts/bootstrap.sh
```

This updates the system, then lets you pick which [package lists](./packages/) to install and which [dotfiles](./stow_packages/) to link.
In Hyprland, press `SUPER + CTRL + Space` or run `bash ~/dotfiles/entry.sh` at any time to open a menu that does either again, updates the system, runs other setup steps, changes the wallpaper or settings, or shuts down.
Two default wallpapers are included. Drop your own into `~/Pictures/wallpapers` to add them to the menu, they are not tracked by git.

### Documentation

- [Display Manager](./docs/display_manager/README.md)
- [Switch Grub Theme](./docs/grub/README.md)
- [KDE Plasma Settings](/docs/kde_plasma/README.md)
- [Bluetooth](./docs/bluetooth/README.md)
- [Monitors](./docs/monitors/README.md)
- [Default Apps](./docs/default_apps/README.md)
- [Theme](./docs/theme/README.md)
- [MongoDB Compass Credential Fix](./docs/mongodb_compass_credentials_fix/README.md)
- [TrackPoint Suspend Fix](./docs/trackpoint_suspend_fix/README.md)

## Software

| Software                                                            | Role                         | Config                                            |
| ------------------------------------------------------------------- | ---------------------------- | ------------------------------------------------- |
| [EndeavourOS](https://endeavouros.com/)                             | OS / Distribution            | -                                                 |
| [yay](https://github.com/Jguer/yay)                                 | Package Manager / AUR Helper | [Packages](./packages/)                           |
| [GNU Stow](https://www.gnu.org/software/stow/)                      | Dotfiles Manager             | [Dotfiles](./stow_packages/)                      |
| [Plasma Login Manager](https://github.com/KDE/plasma-login-manager) | Display Manager              | [Docs](/docs/display_manager/README.md)           |
| [Ly](https://codeberg.org/fairyglade/ly)                            | Experimental Display Manager | [Docs](/docs/display_manager/README.md)           |
| [KDE Plasma](https://kde.org/plasma-desktop)                        | Desktop Environment          | [Docs](/docs/kde_plasma/README.md)                |
| [Hyprland](https://hypr.land/)                                      | Window Manager (I know...)   | [Config](./stow_packages/hypr/)                   |
| [Waybar](https://github.com/Alexays/Waybar)                         | Status Bar (Hyprland)        | [Config](./stow_packages/waybar/)                 |
| [Walker](https://github.com/abenz1267/walker)                       | App Launcher (Hyprland)      | [Config](./stow_packages/walker/)                 |
| [Mako](https://github.com/emersion/mako)                            | Notifications (Hyprland)     | [Config](./stow_packages/mako/)                   |
| [nwg-displays](https://github.com/nwg-piotr/nwg-displays)           | Monitor Layout (Hyprland)    | [Docs](./docs/monitors/README.md)                 |
| [Kitty](https://sw.kovidgoyal.net/kitty/)                           | Terminal Emulator            | [Config](./stow_packages/kitty/)                  |
| [Bash](https://www.gnu.org/software/bash/)                          | Shell                        | [Config](./stow_packages/bash/)                   |
| [Starship](https://starship.rs/)                                    | Shell Prompt                 | -                                                 |
| [Fastfetch](https://github.com/fastfetch-cli/fastfetch)             | System Info                  | [Config](./stow_packages/fastfetch/)              |
| [Neovim](https://neovim.io/)                                        | Main Editor                  | [Config](https://github.com/mmoershe/config.nvim) |
| [Zed](https://zed.dev/)                                             | GUI Editor                   | [Config](./stow_packages/zed/)                    |
| [Lazygit](https://github.com/jesseduffield/lazygit)                 | Git TUI                      | -                                                 |
| [Lazydocker](https://github.com/jesseduffield/lazydocker)           | Docker TUI                   | -                                                 |
| [Firefox](https://www.firefox.com/)                                 | Browser                      | -                                                 |
| [Dolphin](https://apps.kde.org/dolphin/)                            | File Manager                 | -                                                 |
| [Thunderbird](https://www.thunderbird.net/)                         | Mail Client                  | -                                                 |
| [Bitwarden](https://bitwarden.com/)                                 | Password Manager             | -                                                 |

## Links

- [Arch Linux Packages Search](https://archlinux.org/packages/)
- [Arch Linux AUR Packages Search](https://aur.archlinux.org/packages)
- [System maintenance - Arch Wiki](https://wiki.archlinux.org/title/System_maintenance)
