-- Fallback monitor rule (kanshi handles named profiles in userprefs.lua)
hl.monitor({
    output = "",
    mode = "preferred",
    position = "auto",
    scale = 1,
})

require("appearance")
require("animations")
require("userprefs")
require("windowrules")
require("keybindings")
