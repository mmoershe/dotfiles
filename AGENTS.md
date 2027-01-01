# AGENTS.md

This file provides guidance to AI coding agents (Claude Code, and any other AGENTS.md-compatible tool) when working with code in this repository.

## What this repo is

Personal EndeavourOS (Arch-based) dotfiles, distributed across three machines with different package/hardware needs. There is no build/test/lint tooling — this is a collection of shell scripts, GNU Stow packages, and package lists, driven by a single entry point.

## Machines

| Hostname      | Machine                          | Role                                       |
| ------------- | -------------------------------- | ------------------------------------------ |
| **lothric**   | Main tower PC (powerful AMD GPU) | Gaming and local LLM / general workstation |
| **rellana**   | Private laptop                   | Private coding and university              |
| **thiollier** | Work laptop                      | Software development (day job)             |

Every machine has both Hyprland and KDE Plasma installed and set up: Hyprland is mostly used on the laptops, Plasma on the desktop and as a backup everywhere. Changes must keep both sessions working. GNOME is not used; do not add GNOME desktop packages or settings.

There are no machine profiles: which package lists and stow packages a machine gets is picked by hand in a `gum` menu. Do not add hostname/username checks to the scripts or configs.

## Entry point

```bash
bash entry.sh
```

This shows a Walker menu (also on `SUPER + CTRL + Space`) with eight actions, each backed by a script in `scripts/`:

| Menu choice      | Script                        | Function           |
| ---------------- | ----------------------------- | ------------------ |
| update           | `scripts/update.sh`           | `update`           |
| maintenance      | `scripts/maintenance.sh`      | `maintenance`      |
| install packages | `scripts/install_packages.sh` | `install_packages` |
| stow packages    | `scripts/stow_packages.sh`    | `stow_packages`    |
| special install  | `scripts/install_specials.sh` | `special_install`  |
| wallpaper        | `scripts/wallpaper.sh`        | `wallpaper`        |
| settings         | `scripts/settings.sh`         | `settings`         |
| power            | `scripts/power_menu.sh`       | `power_menu`       |

`scripts/menu.sh` holds the two helpers all menus use: `menu` shows a Walker menu with entries written as `"<icon> <label>"` (Nerd Font icons) and prints the label of the choice, `run_in_terminal` runs a script in a new kitty window, since most scripts need a terminal for sudo or `gum`. `special install`, `wallpaper`, `settings` and `power` are submenus. Closing one closes the whole menu, there is deliberately no way back to the previous one.

The menu is only meant for Hyprland. In Plasma or without a graphical session, run the scripts directly, e.g. `bash scripts/update.sh`. `install_packages` and `stow_packages` keep their `gum` menus, because Walker has no multi-select and `bootstrap.sh` runs before Walker is installed.

`wallpaper` lists every file in `~/Pictures/wallpapers`, sets the chosen one with `awww` and links it to `~/.local/state/wallpaper`. On login, `autostart.lua` sets that linked wallpaper again. If there is none yet, or its file is gone, it uses the default wallpaper named in `autostart.lua`. The link is per machine and deliberately not tracked. awww's own cache is not enough for this, because awww deletes it with every new version.

`settings` opens the tools for wifi (`nmtui`), bluetooth (`blueman-manager`), audio (`pavucontrol`) and the monitor layout (`nwg-displays`), and switches the power profile with `powerprofilesctl`. `nmtui` and `powerprofilesctl` ship with EndeavourOS, so they are not in the package lists.

`power` is also what the power button in Waybar opens.

`update` runs `yay -Syu --noconfirm`, which updates both official repo and AUR packages.

`maintenance` is the occasional (every few months) housekeeping run. In order, it: ranks the Arch mirrors with `reflector` (German https mirrors) and the EndeavourOS mirrors with `eos-rankmirrors`, calls `update`, removes orphaned packages (pacman asks for confirmation — deliberately no `--noconfirm`), trims the pacman cache with `paccache` and the yay build cache, and finally only reports unmerged `.pacnew`/`.pacsave` files and failed systemd units. It relies on `reflector`, `eos-rankmirrors` and `pacman-contrib`, which EndeavourOS ships by default, so they are not in the package lists.

All scripts are meant to be sourced (they guard `main`-style execution with `if [[ "${BASH_SOURCE[0]}" == "${0}" ]]`), so each defines a shell function of the same name rather than running top-level code. When editing these, preserve that pattern — other scripts are supposed to be able to rely on `source`ing other scripts and then calling its function.

### Bootstrap (`scripts/bootstrap.sh`)

First-time setup for a fresh machine, used by the Quickstart one-liner in the root `README.md`:

```bash
bash scripts/bootstrap.sh
```

`bootstrap` runs `update`, installs `gum` and `stow` (needed by the menus and by stowing), then runs `install_packages` and `stow_packages`, which each show their menu. Special installs are not part of it. If the set of steps a fresh machine needs changes, update this script rather than only `entry.sh`.

## Package system (`packages/`)

Package lists are plain newline-separated `.txt` files (comments with `#` and empty lines are skipped), named after their purpose: `core`, `code`, `desktop` (apps and services used in both sessions), `hyprland`, `kde`, `games`, `amd_gpu` (GPU tools, ROCm, local LLMs) and `work`. Name new lists by purpose too, not after a machine.

`scripts/install_packages.sh` shows every `packages/*.txt` file in a multi-select menu (`core`, `desktop`, `hyprland` and `kde` are preselected, since every machine needs them) and installs the chosen lists. Lists are auto-discovered, so adding one only means adding a file.

Official repo and AUR packages live in the same lists, because `yay` installs both. Lists are installed with one `yay` call each on purpose: a single unknown package name makes `yay` abort the whole call, so this limits the damage to one list. If a package exists both in the official repos and as an AUR variant (e.g. `foo` and `foo-bin`), prefer the official one (check with `pacman -Si <pkg>`).

## Dotfiles (`stow_packages/`)

Each subdirectory (`bash`, `fastfetch`, `hypr`, `kitty`, `mako`, `mimeapps`, `walker`, `waybar`, `wallpapers`, `zed`) is a GNU Stow package mirroring `$HOME`'s layout. `stow_packages()` (in `scripts/stow_packages.sh`) shows them all in a multi-select menu (everything preselected, auto-discovered) and symlinks the chosen ones into `~`. Unticked packages are left alone, not unstowed; remove one with `stow -D --dir stow_packages --target ~ <package>`. Before stowing `bash`, a pre-existing regular (non-symlink) `~/.bashrc` is moved to `~/.bashrc.bak`, since a fresh install ships one and a single conflict makes stow abort every package.

`wallpapers` only holds two default wallpapers, since this repo is public. Personal ones are dropped into `~/Pictures/wallpapers` by hand and must not be committed. `stow_packages()` creates that directory first, so that stow links the single files into it instead of linking the whole directory, which would put personal wallpapers inside the repo.

`mimeapps` declares the default apps. `hyprland-mimeapps.list` is the real file and `kde-mimeapps.list` a symlink to it, so both sessions open files with the same apps. These per-desktop files take priority over `~/.config/mimeapps.list`, which is deliberately not tracked because apps write machine-specific entries to it. To change a default for a listed type, edit the file in the repo; the Plasma settings and `xdg-mime default` have no effect on it.

The Hyprland monitor layout is set up once per machine with `nwg-displays`, which generates `monitors.lua` and `workspaces.lua` (plus unused `.conf` versions) in `~/.config/hypr`. That directory is a symlink into this repo, so the generated files are listed in `.gitignore`. `hyprland.lua` loads them only if they exist, since a fresh install has none, and otherwise falls back to a rule that fits any monitor. Do not put monitor names into the tracked config.

The look of Qt/KDE apps comes from the Plasma global theme in both sessions: `scripts/special_installs/apply_theme.sh` declares which one, and `hyprland.lua` sets `QT_QPA_PLATFORMTHEME=kde` and adds `~/.config/kdedefaults` to `XDG_CONFIG_DIRS` so that Hyprland uses it too. `~/.config/kdeglobals` and `~/.config/gtk-*` are deliberately not tracked, because Plasma and `kded6` rewrite them.

## Special installs (`scripts/special_installs/`)

One-off installers not tied to the regular package flow (currently Docker setup, cloning a separate `config.nvim` repo into `~/.config/nvim`, creating `~/.ssh` with correct permissions, a template config and an optional ed25519 key, and applying the Plasma global theme). New special installs need a script here plus an entry added to the `options` array and `case` in `scripts/install_specials.sh`.

## Docs (`docs/`)

Each doc is a subdirectory named after its topic (`display_manager`, `grub`, `bluetooth`, `kde_plasma`, `mongodb_compass_credentials_fix`, etc.) containing a `README.md` with manual steps that aren't scripted, plus any files that doc depends on (e.g. `docs/display_manager/blackhole-smooth-240x67.dur`).
New docs follow this same layout: `docs/<topic>/README.md` (and any supporting files alongside it). Every doc is linked under the "Docs" headline in the root `README.md` — if a new doc is added, add a link there too.
