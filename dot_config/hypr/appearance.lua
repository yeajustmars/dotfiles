hl.layer_rule({
    match = { namespace = "waybar" },
    blur = true,
})

hl.config({
    general = {
        gaps_in = 3,
        gaps_out = 8,
        border_size = 2,
        col = {
            active_border = { colors = { "rgba(1E3734ff)", "rgba(29524Dff)" }, angle = 45 },
            inactive_border = { colors = { "rgba(0E120Fff)", "rgba(0E1C18ff)" }, angle = 45 },
        },
        layout = "dwindle",
        resize_on_border = true,
    },
    group = {
        col = {
            border_active = { colors = { "rgba(1E3734ff)", "rgba(29524Dff)" }, angle = 45 },
            border_inactive = { colors = { "rgba(0E120Fcc)", "rgba(0E1C18cc)" }, angle = 45 },
            border_locked_active = { colors = { "rgba(FFFFFFff)", "rgba(FFFFFFff)" }, angle = 45 },
            border_locked_inactive = { colors = { "rgba(FFFFFFcc)", "rgba(FFFFFFcc)" }, angle = 45 },
        },
    },
    decoration = {
        rounding = 10,
        blur = {
            enabled = true,
            size = 4,
            passes = 2,
            new_optimizations = true,
            ignore_opacity = true,
            xray = false,
            brightness = 1.7172,
        },
        shadow = {
            enabled = false,
        },
    },
})
