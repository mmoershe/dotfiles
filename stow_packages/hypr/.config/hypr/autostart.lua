hl.on("hyprland.start", function()
    hl.exec_cmd("/usr/lib/polkit-kde-authentication-agent-1")
    -- Plasma also registers a notification service, so start mako explicitly
    hl.exec_cmd("mako")
    hl.exec_cmd("waybar")
    hl.exec_cmd("hyprpaper")
    hl.exec_cmd("blueman-applet")
    hl.exec_cmd("hypridle")

    hl.exec_cmd("zeditor", { workspace = "1" })
    hl.exec_cmd("claude-desktop", { workspace = "2" })
    hl.exec_cmd("kitty", { workspace = "3" })
    hl.exec_cmd("firefox", { workspace = "4" })

    hl.dispatch(hl.dsp.focus({ workspace = "1" }))
end)
