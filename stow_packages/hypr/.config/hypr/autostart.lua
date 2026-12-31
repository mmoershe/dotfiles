hl.on("hyprland.start", function()
    hl.exec_cmd("/usr/lib/polkit-kde-authentication-agent-1")
    -- Plasma also registers a notification service, so start mako explicitly
    hl.exec_cmd("mako")
    hl.exec_cmd("waybar")
    hl.exec_cmd("awww-daemon")
    -- The wallpaper menu links the last choice to ~/.local/state/wallpaper. Without one, use the default
    hl.exec_cmd(
        [[awww img --transition-type none "$(readlink -e ~/.local/state/wallpaper || echo ~/Pictures/wallpapers/arch_linux_glitch.png)"]]
    )
    hl.exec_cmd("blueman-applet")
    hl.exec_cmd("hypridle")
    -- Walker gets its results from elephant. Started here and not with "elephant service enable",
    -- because apps launched from Walker inherit its environment and systemd lacks XDG_MENU_PREFIX
    hl.exec_cmd("elephant")
    -- Optional, but opens Walker faster
    hl.exec_cmd("walker --gapplication-service")

    hl.exec_cmd("zeditor", { workspace = "1" })
    hl.exec_cmd("claude-desktop", { workspace = "2" })
    hl.exec_cmd("kitty", { workspace = "3" })
    hl.exec_cmd("firefox", { workspace = "4" })

    hl.dispatch(hl.dsp.focus({ workspace = "1" }))
end)
