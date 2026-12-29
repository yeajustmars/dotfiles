local GTK_THEME = "Poimandres-Light"
local ICON_THEME = "Tela-circle-blue"
local COLOR_SCHEME = "prefer-light"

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
            active_border = { colors = { "rgba(056b94ff)", "rgba(204996ff)" }, angle = 45 },
            inactive_border = { colors = { "rgba(dce5eecc)", "rgba(687588cc)" }, angle = 45 },
        },
        layout = "dwindle",
        resize_on_border = true,
    },
    group = {
        col = {
            border_active = { colors = { "rgba(056b94ff)", "rgba(204996ff)" }, angle = 45 },
            border_inactive = { colors = { "rgba(dce5eecc)", "rgba(687588cc)" }, angle = 45 },
            border_locked_active = { colors = { "rgba(056b94ff)", "rgba(204996ff)" }, angle = 45 },
            border_locked_inactive = { colors = { "rgba(dce5eecc)", "rgba(687588cc)" }, angle = 45 },
        },
    },
    decoration = {
        rounding = 10,
        shadow = {
            enabled = true,
            range = 10,
            render_power = 3,
            color = "rgba(27, 34, 48, 0.12)",
        },
        blur = {
            enabled = true,
            size = 6,
            passes = 3,
            new_optimizations = true,
            ignore_opacity = true,
            xray = false,
        },
    },
})
