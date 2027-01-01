# Monitors (Hyprland)

The monitor layout is set up once per machine with [nwg-displays](https://github.com/nwg-piotr/nwg-displays).
Plasma has its own display settings and is not affected.

1. Connect all monitors and open **settings > monitors** in the menu (`SUPER + CTRL + Space`), or run `nwg-displays` in Hyprland
2. Drag the monitors into place, choose mode and scale, then click **Apply**
3. Click **Workspaces** to assign workspaces to monitors, then log out and in again

This generates `monitors.lua` and `workspaces.lua` in `~/.config/hypr`, which `hyprland.lua` loads.
They differ on every machine, so git ignores them.

## Good to know

- Only the last applied layout is active. Save layouts for different desks as profiles and select them in `nwg-displays`
- Monitors without a saved layout use their preferred mode and are placed to the right
- Layouts belong to the port. Enable **Use description** to tie them to the monitor itself
- `SUPER + SHIFT + CTRL + 1` and `2` move the current workspace to the first or second monitor, counted from top to bottom, then left to right

## Links

- [Monitors - Hyprland Wiki](https://wiki.hypr.land/configuring/core/monitors/)
