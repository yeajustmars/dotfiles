hl.config({
    decoration = {
        active_opacity = 0.95,
        inactive_opacity = 0.85,
        fullscreen_opacity = 1.0,
    },
    input = {
        kb_layout = "us",
        kb_variant = "altgr-intl",
    },
})

hl.on("hyprland.start", function()
    hl.exec_cmd("waybar")
    hl.exec_cmd("hypridle")
    hl.exec_cmd("wl-paste --watch cliphist store")
    hl.exec_cmd("kanshi -c ~/.config/kanshi/config")
    hl.exec_cmd("bluetoothctl power on")
    hl.exec_cmd("sleep 2 && bluetoothctl connect C9:26:02:27:F6:6C")
end)
