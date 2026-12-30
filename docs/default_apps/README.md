# Default Apps

Default apps for Hyprland and KDE Plasma are set in [`hyprland-mimeapps.list`](../../stow_packages/mimeapps/.config/hyprland-mimeapps.list).
`kde-mimeapps.list` is a symlink to it, so both sessions use the same apps.

For the file types in that list, changes in the Plasma settings or with `xdg-mime default` have no effect.
All other types use `~/.config/mimeapps.list`, which is not part of this repo.

## Add or change a default app

1. Find the type of the file:

```bash
xdg-mime query filetype test.txt
```

2. Find the name of the app:

```bash
ls /usr/share/applications
```

3. Add or change the line in `hyprland-mimeapps.list`. The first installed app is used:

```ini
text/plain=org.kde.kate.desktop;org.kde.kwrite.desktop
```

4. Check the result:

```bash
xdg-mime query default text/plain
```

## Links

- [XDG MIME Applications - Arch Wiki](https://wiki.archlinux.org/title/XDG_MIME_Applications)
