# Theme

Hyprland and KDE Plasma share one look: the Plasma global theme. It sets the colors, icons and widget style of KDE apps like Dolphin.

- [`apply_theme.sh`](../../scripts/special_installs/apply_theme.sh) declares which global theme is used.
- [`hyprland.lua`](../../stow_packages/hypr/.config/hypr/hyprland.lua) tells Qt apps in Hyprland to use it. Without that, they fall back to a plain light look.

## Apply the theme

Needed once on a new machine. Until then, KDE apps in Hyprland are light if Plasma was never started.

1. Run `bash ~/dotfiles/entry.sh`
2. Choose `special install` -> `apply theme`
3. Restart open apps

## Change the theme

1. List the installed themes:

```bash
plasma-apply-lookandfeel --list
```

2. Change `GLOBAL_THEME` in `apply_theme.sh` and apply it again.

A theme picked in the Plasma settings also works in both sessions, but is not saved in this repo.

## GTK apps

The KDE service `kded6` copies the theme to GTK apps (`~/.config/gtk-3.0`, `~/.config/gtk-4.0` and `gsettings`).
It runs in both sessions, so there is nothing to set by hand. Log out and in again if GTK apps still look different.

## Links

- [Uniform look for Qt and GTK applications - Arch Wiki](https://wiki.archlinux.org/title/Uniform_look_for_Qt_and_GTK_applications)
