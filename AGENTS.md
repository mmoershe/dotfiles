# AGENTS.md

This file provides guidance to AI coding agents (Claude Code, and any other AGENTS.md-compatible tool) when working with code in this repository.

## What this repo is

Personal EndeavourOS (Arch-based) dotfiles, distributed across three machines with different package/hardware needs. There is no build/test/lint tooling — this is a collection of shell scripts, GNU Stow packages, and package lists, driven by a single entry point.

## Machine profiles

Three machines, each with its own profile name. The profile is resolved from `$(whoami)`, and on every machine the login username, hostname, and profile name are the same — so `install_packages` normally auto-detects the right profile with no argument.

| Profile       | Machine                          | Role                                       |
| ------------- | -------------------------------- | ------------------------------------------ |
| **lothric**   | Main tower PC (powerful AMD GPU) | Gaming and local LLM / general workstation |
| **rellana**   | Private laptop                   | Private coding and university              |
| **thiollier** | Work laptop                      | Software development (day job)             |

Which package lists and config each profile actually installs is defined in `install_packages.sh` — treat that script as the source of truth, not this table.

## Entry point

```bash
bash entry.sh
```

This shows a `gum choose` menu with five actions, each backed by a script in `scripts/`:

| Menu choice      | Script                        | Function           |
| ---------------- | ----------------------------- | ------------------ |
| update           | `scripts/update.sh`           | `update`           |
| maintenance      | `scripts/maintenance.sh`      | `maintenance`      |
| install packages | `scripts/install_packages.sh` | `install_packages` |
| stow packages    | `scripts/stow_packages.sh`    | `stow_packages`    |
| special install  | `scripts/install_specials.sh` | `special_install`  |

`update` runs `yay -Syu --noconfirm`, which updates both official repo and AUR packages.

`maintenance` is the occasional (every few months) housekeeping run. In order, it: ranks the Arch mirrors with `reflector` (German https mirrors) and the EndeavourOS mirrors with `eos-rankmirrors`, calls `update`, removes orphaned packages (pacman asks for confirmation — deliberately no `--noconfirm`), trims the pacman cache with `paccache` and the yay build cache, and finally only reports unmerged `.pacnew`/`.pacsave` files and failed systemd units. It relies on `reflector`, `eos-rankmirrors` and `pacman-contrib`, which EndeavourOS ships by default, so they are not in the package lists.

All scripts are meant to be sourced (they guard `main`-style execution with `if [[ "${BASH_SOURCE[0]}" == "${0}" ]]`), so each defines a shell function of the same name rather than running top-level code. When editing these, preserve that pattern — other scripts are supposed to be able to rely on `source`ing other scripts and then calling its function.

### Bootstrap (`scripts/bootstrap.sh`)

First-time setup for a fresh machine, used by the Quickstart one-liner in the root `README.md`:

```bash
bash scripts/bootstrap.sh
```

`bootstrap` sources and runs `update`, `install_packages`, and `stow_packages` in that order. Only stowing shows a menu; packages are installed with no profile argument (the profile is auto-detected from `$(whoami)`). Special installs are not part of it. If the set of steps a fresh machine needs changes, update this script rather than only `entry.sh`.

## Package system (`packages/`)

Package lists are plain newline-separated `.txt` files (comments with `#` and empty lines are skipped), split by category: `core.txt`, `code.txt`, `hyprland.txt`, `desktop.txt`, `games.txt`, plus optional per-machine files named after the profile (currently only `lothric.txt`) for machine-specific pacman packages. `packages/aur/` uses the same naming for AUR (yay) packages, but only contains the lists that are actually needed (currently `code.txt`, `desktop.txt`, `games.txt`, `lothric.txt`, `thiollier.txt`).

`scripts/install_packages.sh` hardcodes which of these files get installed and in what order — it is **not** auto-discovered from the directory contents. The lists shared by all profiles (`core`, `code`, `hyprland`, `desktop`, plus the AUR `code` and `desktop`) are installed unconditionally; the remaining lists sit in per-profile blocks (`lothric`/`thiollier`). When adding a package list file, you must also wire it into `install_packages()`, either as a shared list or in the matching profile block. Profile defaults to `$(whoami)`, so a machine's hostname/username is expected to match one of the three profile names; an unknown profile is not an error — it prints a warning and installs only the shared lists.

Prefer official repo (pacman) packages over AUR ones: before adding a package to `packages/aur/`, check whether it exists in the official repos (`pacman -Si <pkg>`) and if so, put it in the matching `packages/*.txt` list instead. Only use `packages/aur/` for packages that are not available in the official repos.

## Dotfiles (`stow_packages/`)

Each subdirectory (`bash`, `fastfetch`, `hypr`, `kitty`, `mako`, `waybar`, `wofi`, `wallpapers`, `zed`) is a GNU Stow package mirroring `$HOME`'s layout. `stow_packages()` (in `scripts/stow_packages.sh`) shows them all in a multi-select menu (everything preselected, auto-discovered) and symlinks the chosen ones into `~`. Unticked packages are left alone, not unstowed; remove one with `stow -D --dir stow_packages --target ~ <package>`. Before stowing `bash`, a pre-existing regular (non-symlink) `~/.bashrc` is moved to `~/.bashrc.bak`, since a fresh install ships one and a single conflict makes stow abort every package.

## Special installs (`scripts/special_installs/`)

One-off installers not tied to the regular package flow (currently Docker setup, cloning a separate `config.nvim` repo into `~/.config/nvim`, loading `guides/gnome_settings/gnome-settings.ini` via `dconf load`, and creating `~/.ssh` with correct permissions, a template config and an optional ed25519 key). New special installs need a script here plus an entry added to the `options` array and if-chain in `scripts/install_specials.sh`.

## Guides (`guides/`)

Each guide is a subdirectory named after its topic (`display_manager`, `grub`, `bluetooth`, `gnome_settings`, `mongodb_compass_credentials_fix`, etc.) containing a `README.md` with manual steps that aren't scripted, plus any files that guide depends on (e.g. `guides/display_manager/blackhole-smooth-240x67.dur`, `guides/gnome_settings/gnome-settings.ini`).
New guides follow this same layout: `guides/<topic>/README.md` (and any supporting files alongside it). These are linked from the root `README.md` — if a new guide is added, add a link there too.
