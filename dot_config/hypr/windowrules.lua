-- Ignore maximize requests from apps (prevents terminals/apps opening full-workspace)
hl.window_rule({
    name = "suppress-maximize-events",
    match = { class = ".*" },
    suppress_event = "maximize",
})

-- Idle inhibit when fullscreen
hl.window_rule({
    match = { class = "^(.*vlc.*)$|^(.*mpv.*)$|^(.*[Ss]potify.*)$" },
    idle_inhibit = "fullscreen",
})
hl.window_rule({
    match = { class = "^(.*firefox.*)$|^(.*chromium.*)$|^(.*google-chrome.*)$" },
    idle_inhibit = "fullscreen",
})

-- Picture-in-Picture
hl.window_rule({
    match = { title = "^([Pp]icture[-\\s]?[Ii]n[-\\s]?[Pp]icture)(.*)$" },
    tag = "+picture-in-picture",
})
hl.window_rule({
    match = { tag = "picture-in-picture" },
    float = true,
    pin = true,
    keep_aspect_ratio = true,
    move = "73% 72%",
    size = "25% 25%",
})

-- App opacity overrides (active / inactive / fullscreen)
hl.window_rule({
    match = { class = "^(firefox)$" },
    opacity = "0.95 override 0.85 override 1.0 override",
})
hl.window_rule({
    match = { class = "^(kitty)$" },
    opacity = "0.92 override 0.85 override 1.0 override",
})
hl.window_rule({
    match = { class = "^(org.kde.dolphin)$" },
    opacity = "0.95 override 0.80 override 1.0 override",
})
hl.window_rule({
    match = { class = "^([Ss]potify)$" },
    opacity = "0.70 override 0.70 override 1.0 override",
})
hl.window_rule({
    match = {
        class = "^(blueman-manager|nm-applet|nm-connection-editor|org.kde.polkit-kde-authentication-agent-1|org.freedesktop.impl.portal.desktop.gtk|org.freedesktop.impl.portal.desktop.hyprland)$",
    },
    opacity = "0.80 override 0.70 override 1.0 override",
})

-- Signal
hl.window_rule({
    match = { class = "^(Signal)$" },
    opacity = "0.80 0.80",
    float = true,
})

-- JetBrains dropdown/popup focus fix
hl.window_rule({
    match = {
        class = "^(.*jetbrains.*)$",
        title = "^(win[0-9]+)$",
    },
    no_initial_focus = true,
})

-- Layer rules
hl.layer_rule({
    match = { namespace = "rofi" },
    blur = true,
    ignore_alpha = 0,
})
hl.layer_rule({
    match = { namespace = "notifications" },
    blur = true,
    ignore_alpha = 0,
})
hl.layer_rule({
    match = { namespace = "logout_dialog" },
    blur = true,
})
