local mainMod  = "SUPER"
local terminal = "kitty"
local editor   = "nvim"
local explorer = "dolphin"
local browser  = "firefox"

-- Native helper: nudge floating windows by px, or move tiled windows by direction
local function move_active(dx, dy, dir)
    return function()
        local w = hl.get_active_window()
        if w and w.floating then
            hl.dispatch(hl.dsp.window.move({ x = dx, y = dy, relative = true }))
        else
            hl.dispatch(hl.dsp.window.move({ direction = dir }))
        end
    end
end

-- Window Management
hl.bind(mainMod .. " + Q", hl.dsp.window.close(), { description = "Close focused window" })
hl.bind("ALT + F4", hl.dsp.window.close(), { description = "Close focused window" })
hl.bind(mainMod .. " + Delete", hl.dsp.exit(), { description = "Exit Hyprland session" })
hl.bind(mainMod .. " + W", function()
    local w = hl.get_active_window()
    if not w then return end

    if w.fullscreen ~= 0 then
        hl.dispatch(hl.dsp.window.fullscreen_state({ window = w, internal = 0, client = 0, action = "set" }))
    end

    if w.floating then
        if w.pinned then
            hl.dispatch(hl.dsp.window.pin({ window = w }))
        end
        hl.dispatch(hl.dsp.window.float({ window = w, action = "unset" }))
    else
        hl.dispatch(hl.dsp.window.float({ window = w, action = "set" }))
    end
end, { description = "Toggle floating" })
hl.bind(mainMod .. " + G", hl.dsp.group.toggle(), { description = "Toggle group" })
hl.bind("SHIFT + F11", hl.dsp.window.fullscreen({ mode = "fullscreen", action = "toggle" }), { description = "Toggle fullscreen" })
hl.bind(mainMod .. " + L", hl.dsp.exec_cmd("pidof hyprlock || hyprlock"), { description = "Lock screen" })
hl.bind(mainMod .. " + SHIFT + F", hl.dsp.window.pin(), { description = "Toggle pin on focused window" })
hl.bind("CONTROL + ALT + Delete", hl.dsp.exec_cmd("pkill -x wlogout || wlogout"), { description = "Logout menu" })
hl.bind("Alt_R + Control_R", hl.dsp.exec_cmd("pkill -SIGUSR1 waybar || waybar"), { description = "Toggle waybar" })

-- Group Navigation
hl.bind(mainMod .. " + CONTROL + H", hl.dsp.group.prev(), { description = "Previous window in group" })
hl.bind(mainMod .. " + CONTROL + L", hl.dsp.group.next(), { description = "Next window in group" })

-- Change Focus
hl.bind(mainMod .. " + Left", hl.dsp.focus({ direction = "left" }), { description = "Focus left" })
hl.bind(mainMod .. " + Right", hl.dsp.focus({ direction = "right" }), { description = "Focus right" })
hl.bind(mainMod .. " + Up", hl.dsp.focus({ direction = "up" }), { description = "Focus up" })
hl.bind(mainMod .. " + Down", hl.dsp.focus({ direction = "down" }), { description = "Focus down" })
hl.bind("ALT + Tab", hl.dsp.window.cycle_next({ next = true }), { description = "Cycle focus" })

-- Resize Active Window
hl.bind(mainMod .. " + SHIFT + Right", hl.dsp.window.resize({ x = 30, y = 0, relative = true }), { repeating = true, description = "Resize window right" })
hl.bind(mainMod .. " + SHIFT + Left", hl.dsp.window.resize({ x = -30, y = 0, relative = true }), { repeating = true, description = "Resize window left" })
hl.bind(mainMod .. " + SHIFT + Up", hl.dsp.window.resize({ x = 0, y = -30, relative = true }), { repeating = true, description = "Resize window up" })
hl.bind(mainMod .. " + SHIFT + Down", hl.dsp.window.resize({ x = 0, y = 30, relative = true }), { repeating = true, description = "Resize window down" })

-- Move Active Window Across Workspace
hl.bind(mainMod .. " + SHIFT + CONTROL + Left", move_active(-30, 0, "left"), { repeating = true, description = "Move active window left" })
hl.bind(mainMod .. " + SHIFT + CONTROL + Right", move_active(30, 0, "right"), { repeating = true, description = "Move active window right" })
hl.bind(mainMod .. " + SHIFT + CONTROL + Up", move_active(0, -30, "up"), { repeating = true, description = "Move active window up" })
hl.bind(mainMod .. " + SHIFT + CONTROL + Down", move_active(0, 30, "down"), { repeating = true, description = "Move active window down" })

-- Move/Resize With Mouse
hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(), { mouse = true, description = "Hold to move window" })
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true, description = "Hold to resize window" })
hl.bind(mainMod .. " + Z", hl.dsp.window.drag(), { mouse = true, description = "Hold to move window" })
hl.bind(mainMod .. " + X", hl.dsp.window.resize(), { mouse = true, description = "Hold to resize window" })

-- Layout Split
hl.bind(mainMod .. " + J", hl.dsp.layout("togglesplit"), { description = "Toggle split" })

-- Apps
hl.bind(mainMod .. " + Return", hl.dsp.exec_cmd(terminal), { description = "Terminal emulator" })
hl.bind(mainMod .. " + T", hl.dsp.exec_cmd(terminal), { description = "Terminal emulator" })
hl.bind(mainMod .. " + E", hl.dsp.exec_cmd(explorer), { description = "File explorer" })
hl.bind(mainMod .. " + C", hl.dsp.exec_cmd(terminal .. " -e " .. editor), { description = "Text editor" })
hl.bind(mainMod .. " + B", hl.dsp.exec_cmd(browser), { description = "Web browser" })
hl.bind("CONTROL + SHIFT + Escape", hl.dsp.exec_cmd(terminal .. " -e btop"), { description = "System monitor" })

-- Rofi Menus
hl.bind(mainMod .. " + A", hl.dsp.exec_cmd("pkill -x rofi || rofi -show drun"), { description = "Application finder" })
hl.bind(mainMod .. " + TAB", hl.dsp.exec_cmd("pkill -x rofi || rofi -show window"), { description = "Window switcher" })
hl.bind(mainMod .. " + SHIFT + E", hl.dsp.exec_cmd("pkill -x rofi || rofi -show filebrowser"), { description = "File finder" })
hl.bind(mainMod .. " + V", hl.dsp.exec_cmd("pkill -x rofi || cliphist list | rofi -dmenu | cliphist decode | wl-copy"), { description = "Clipboard history" })

-- Audio Controls (custom F8/F9/F10 binds; XF86Audio* & other F-keys left unbound)
hl.bind("F8", hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"), { locked = true, description = "Toggle mute output" })
hl.bind("F9", hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"), { locked = true, repeating = true, description = "Decrease volume" })
hl.bind("F10", hl.dsp.exec_cmd("wpctl set-volume -l 1.0 @DEFAULT_AUDIO_SINK@ 5%+"), { locked = true, repeating = true, description = "Increase volume" })

-- Media Controls
hl.bind("XF86AudioPlay", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true, description = "Play/pause media" })
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true, description = "Play/pause media" })
hl.bind("XF86AudioNext", hl.dsp.exec_cmd("playerctl next"), { locked = true, description = "Next media" })
hl.bind("XF86AudioPrev", hl.dsp.exec_cmd("playerctl previous"), { locked = true, description = "Previous media" })

-- Brightness Controls
hl.bind("XF86MonBrightnessUp", hl.dsp.exec_cmd("brightnessctl set 5%+"), { locked = true, repeating = true, description = "Increase brightness" })
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("brightnessctl set 5%-"), { locked = true, repeating = true, description = "Decrease brightness" })

-- Displays & Utilities
hl.bind(mainMod .. " + SHIFT + K", hl.dsp.exec_cmd("kanshictl reload"), { description = "Reload kanshi displays" })
hl.bind(mainMod .. " + K", hl.dsp.exec_cmd("hyprctl switchxkblayout all next"), { locked = true, description = "Toggle keyboard layout" })

-- Screen Capture
hl.bind("F3", hl.dsp.exec_cmd("grim"), { description = "Full screenshot" })
hl.bind(mainMod .. " + SHIFT + P", hl.dsp.exec_cmd("hyprpicker -an"), { description = "Color picker" })
hl.bind(mainMod .. " + P", hl.dsp.exec_cmd('grim -g "$(slurp)" - | wl-copy'), { description = "Snip screen to clipboard" })
hl.bind("Print", hl.dsp.exec_cmd("grim - | wl-copy"), { locked = true, description = "Print all monitors to clipboard" })

-- Workspaces 1-10
for i = 1, 10 do
    local key = tostring(i % 10)
    hl.bind(mainMod .. " + " .. key, hl.dsp.focus({ workspace = i }), { description = "Workspace " .. i })
    hl.bind(mainMod .. " + SHIFT + " .. key, hl.dsp.window.move({ workspace = i }), { description = "Move to workspace " .. i })
    hl.bind(mainMod .. " + ALT + " .. key, hl.dsp.window.move({ workspace = i, follow = false }), { description = "Move silently to workspace " .. i })
end

-- Relative & Empty Workspaces
hl.bind(mainMod .. " + CONTROL + Right", hl.dsp.focus({ workspace = "r+1" }), { description = "Next workspace" })
hl.bind(mainMod .. " + CONTROL + Left", hl.dsp.focus({ workspace = "r-1" }), { description = "Previous workspace" })
hl.bind(mainMod .. " + CONTROL + Down", hl.dsp.focus({ workspace = "empty" }), { description = "Nearest empty workspace" })
hl.bind(mainMod .. " + CONTROL + ALT + Right", hl.dsp.window.move({ workspace = "r+1" }), { description = "Move window to next workspace" })
hl.bind(mainMod .. " + CONTROL + ALT + Left", hl.dsp.window.move({ workspace = "r-1" }), { description = "Move window to previous workspace" })
hl.bind(mainMod .. " + mouse_down", hl.dsp.focus({ workspace = "e+1" }), { description = "Next existing workspace" })
hl.bind(mainMod .. " + mouse_up", hl.dsp.focus({ workspace = "e-1" }), { description = "Previous existing workspace" })

-- Scratchpad (Special Workspace)
hl.bind(mainMod .. " + S", hl.dsp.workspace.toggle_special(""), { description = "Toggle scratchpad" })
hl.bind(mainMod .. " + SHIFT + S", hl.dsp.window.move({ workspace = "special" }), { description = "Move to scratchpad" })
hl.bind(mainMod .. " + ALT + S", hl.dsp.window.move({ workspace = "special", follow = false }), { description = "Move to scratchpad (silent)" })

-- Theme/wallpaper switching --
local bin = os.getenv("HOME") .. "/.local/bin"

-- Theme & Wallpaper Switchers
hl.bind(mainMod .. " + SHIFT + T", hl.dsp.exec_cmd("pkill -x rofi || " .. bin .. "/theme-switch"), { description = "Select theme" })
hl.bind(mainMod .. " + SHIFT + W", hl.dsp.exec_cmd("pkill -x rofi || " .. bin .. "/wallpaper-switch"), { description = "Select theme wallpaper" })
hl.bind(mainMod .. " + ALT + W", hl.dsp.exec_cmd("pkill -x rofi || " .. bin .. "/wallpaper-switch --all"), { description = "Select any wallpaper" })
