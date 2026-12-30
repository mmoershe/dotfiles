# TrackPoint Suspend Fix

On the ThinkPad X1 Carbon Gen 6 (**rellana**), the TrackPoint and the three mouse buttons above the touchpad sometimes stop working after waking from suspend. The touchpad itself, including its clicks, keeps working.

The buttons belong to the TrackPoint, not to the touchpad. After some wake-ups the kernel doesn't reattach the TrackPoint's driver, so the whole device disappears. This has nothing to do with Hyprland or Plasma.

## Fix

Make the kernel look for the TrackPoint again (no reboot needed):

```bash
for d in /sys/bus/serio/devices/*; do grep -q "RMI4 PS/2 pass-through" "$d/description" && echo -n rescan | sudo tee "$d/drvctl"; done
```

If that doesn't help, reload the mouse drivers. The touchpad stops working for a few seconds, the keyboard doesn't:

```bash
sudo modprobe -r rmi_smbus psmouse; sudo modprobe psmouse
```

## Check

List the ports and their drivers. The `RMI4 PS/2 pass-through` line is the TrackPoint and should end in `psmouse`. If nothing follows the arrow, the driver is missing:

```bash
for d in /sys/bus/serio/devices/*; do echo "$(cat "$d/description") -> $(basename "$(readlink "$d/driver")")"; done
```

## Links

- [Touchpad and/or trackpoint stop working after S3 suspend on Lenovo X1 Carbon 6th - Launchpad](https://bugs.launchpad.net/ubuntu/+source/linux/+bug/1791427)
