local mainMod  = "SUPER"
local terminal = "ghostty"
local menu     = "fuzzel"

-- Waybar shows a submap's name while it is open, so each name lists its keys.

-- VoxType (Speech-to-text)
local voxMenu = "Recording: Alt+Space stop | Esc cancel"
hl.bind("CTRL + ALT + V", hl.dsp.exec_cmd("voxtype paste-last"))
hl.bind("ALT + Space", hl.dsp.exec_cmd("voxtype record start"))
hl.bind("ALT + Space", hl.dsp.submap(voxMenu))
hl.define_submap(voxMenu, function()
    hl.bind("ALT + Space", hl.dsp.exec_cmd("voxtype record stop"))
    hl.bind("ALT + Space", hl.dsp.submap("reset"))
    hl.bind("escape", hl.dsp.exec_cmd("voxtype record cancel"))
    hl.bind("escape", hl.dsp.submap("reset"))
end)

hl.bind(mainMod .. " + Return", hl.dsp.exec_cmd(terminal))
hl.bind(mainMod .. " + B", hl.dsp.exec_cmd("~/bin/bar-style.sh toggle"))
-- Notification panel. Does nothing unless swaync is running.
hl.bind(mainMod .. " + N", hl.dsp.exec_cmd("pgrep -x swaync && swaync-client --toggle-panel --skip-wait"))
hl.bind(mainMod .. " + Q", hl.dsp.window.close())
hl.bind(mainMod .. " + E", hl.dsp.exec_cmd("edit-in-nvim.sh"))
hl.bind(mainMod .. " + F", hl.dsp.window.float({ action = "toggle" }))
hl.bind(mainMod .. " + Space", hl.dsp.exec_cmd(menu))

-- Volume, brightness and media keys
hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+"), { repeating = true })
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"), { repeating = true })
hl.bind("XF86AudioMute", hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"))
hl.bind("XF86AudioMicMute", hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"))
hl.bind("XF86MonBrightnessUp", hl.dsp.exec_cmd("brightnessctl set +5%"), { repeating = true })
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("brightnessctl -n2 set 5%-"), { repeating = true }) -- -n2 stops it going black
hl.bind("XF86AudioPlay", hl.dsp.exec_cmd("playerctl play-pause"))
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"))
hl.bind("XF86AudioNext", hl.dsp.exec_cmd("playerctl next"))
hl.bind("XF86AudioPrev", hl.dsp.exec_cmd("playerctl previous"))

-- Bar submap
local barMenu = "Bar: S style | B bluetooth | W wifi | HL light | JK vol | M mute"
hl.bind("ALT + B", hl.dsp.submap(barMenu))
hl.define_submap(barMenu, function()
    -- Switch to the next bar style
    hl.bind("S", hl.dsp.exec_cmd("~/bin/bar-style.sh next"))
    hl.bind("S", hl.dsp.submap("reset"))
    hl.bind("B", hl.dsp.exec_cmd("blueman-manager"))
    hl.bind("B", hl.dsp.submap("reset"))
    hl.bind("W", hl.dsp.exec_cmd("ghostty --title=nmtui-connect --command=nmtui-connect"))
    hl.bind("W", hl.dsp.submap("reset"))
    hl.bind("H", hl.dsp.exec_cmd("brightnessctl set 5%-"), { repeating = true })
    hl.bind("left", hl.dsp.exec_cmd("brightnessctl set 5%-"), { repeating = true })
    hl.bind("L", hl.dsp.exec_cmd("brightnessctl set +5%"), { repeating = true })
    hl.bind("right", hl.dsp.exec_cmd("brightnessctl set +5%"), { repeating = true })
    hl.bind("J", hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"), { repeating = true })
    hl.bind("down", hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"), { repeating = true })
    hl.bind("K", hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%+"), { repeating = true })
    hl.bind("up", hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%+"), { repeating = true })
    hl.bind("M", hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"), { repeating = true })
    hl.bind("escape", hl.dsp.submap("reset"))
end)

-- Resize windows submap
local resizeMenu = "Resize: Arrows or HJKL | Esc done"
hl.bind("ALT + R", hl.dsp.submap(resizeMenu))
hl.define_submap(resizeMenu, function()
    hl.bind("right", hl.dsp.window.resize({ x = 10, y = 0 }), { repeating = true })
    hl.bind("L", hl.dsp.window.resize({ x = 10, y = 0 }), { repeating = true })
    hl.bind("left", hl.dsp.window.resize({ x = -10, y = 0 }), { repeating = true })
    hl.bind("H", hl.dsp.window.resize({ x = -10, y = 0 }), { repeating = true })
    hl.bind("up", hl.dsp.window.resize({ x = 0, y = -10 }), { repeating = true })
    hl.bind("K", hl.dsp.window.resize({ x = 0, y = -10 }), { repeating = true })
    hl.bind("down", hl.dsp.window.resize({ x = 0, y = 10 }), { repeating = true })
    hl.bind("J", hl.dsp.window.resize({ x = 0, y = 10 }), { repeating = true })
    hl.bind("escape", hl.dsp.submap("reset"))
end)

-- Power menu submap
-- Shift guards the keys that close everything.
local powerMenu = "Power: L lock | S suspend | +Shift: E log out, R reboot, P off"
hl.bind("ALT + Q", hl.dsp.submap(powerMenu))
hl.define_submap(powerMenu, function()
    hl.bind("L", hl.dsp.exec_cmd("physlock"))
    hl.bind("L", hl.dsp.submap("reset"))
    hl.bind("S", hl.dsp.exec_cmd("systemctl suspend"))
    hl.bind("S", hl.dsp.submap("reset"))
    hl.bind("SHIFT + E", hl.dsp.exit())
    hl.bind("SHIFT + R", hl.dsp.exec_cmd("reboot"))
    hl.bind("SHIFT + R", hl.dsp.submap("reset"))
    hl.bind("SHIFT + P", hl.dsp.exec_cmd("shutdown now"))
    hl.bind("SHIFT + P", hl.dsp.submap("reset"))
    hl.bind("escape", hl.dsp.submap("reset"))
end)

-- Screenshot submap
-- Key: save the screenshot and copy it to the clipboard.
-- Shift + key: open it in Satty to mark up. Enter then saves, copies and closes.
local shotDir = "$HOME/Media/screenshots/"
local function screenshot(mode, folder)
    return hl.dsp.exec_cmd("hyprshot " .. mode .. " -o " .. shotDir .. folder)
end
local function screenshotEdit(mode, folder)
    local dir = shotDir .. folder
    return hl.dsp.exec_cmd("mkdir -p " .. dir .. " && hyprshot " .. mode .. " --raw | satty -f - -o " .. dir
        .. "/%Y-%m-%d-%H%M%S_satty.png --copy-command wl-copy"
        .. " --actions-on-enter save-to-clipboard,save-to-file,exit")
end
local shotMenu = "Screenshot: S area | F monitor | A window | +Shift edit"
hl.bind("ALT + S", hl.dsp.submap(shotMenu))
hl.define_submap(shotMenu, function()
    -- Current monitor
    hl.bind("F", screenshot("-m output -m active", "full"))
    hl.bind("F", hl.dsp.submap("reset"))
    hl.bind("SHIFT + F", screenshotEdit("-m output -m active", "full"))
    hl.bind("SHIFT + F", hl.dsp.submap("reset"))
    -- Selected area
    hl.bind("S", screenshot("-m region", "area"))
    hl.bind("S", hl.dsp.submap("reset"))
    hl.bind("SHIFT + S", screenshotEdit("-m region", "area"))
    hl.bind("SHIFT + S", hl.dsp.submap("reset"))
    -- Active window
    hl.bind("A", screenshot("-m window -m active", "active"))
    hl.bind("A", hl.dsp.submap("reset"))
    hl.bind("SHIFT + A", screenshotEdit("-m window -m active", "active"))
    hl.bind("SHIFT + A", hl.dsp.submap("reset"))
    hl.bind("escape", hl.dsp.submap("reset"))
end)

-- Workspaces

-- Move focus with mainMod + arrow keys
hl.bind(mainMod .. " + left", hl.dsp.focus({ direction = "left" }))
hl.bind(mainMod .. " + H", hl.dsp.focus({ direction = "left" }))
hl.bind(mainMod .. " + right", hl.dsp.focus({ direction = "right" }))
hl.bind(mainMod .. " + L", hl.dsp.focus({ direction = "right" }))
hl.bind(mainMod .. " + up", hl.dsp.focus({ direction = "up" }))
hl.bind(mainMod .. " + K", hl.dsp.focus({ direction = "up" }))
hl.bind(mainMod .. " + down", hl.dsp.focus({ direction = "down" }))
hl.bind(mainMod .. " + J", hl.dsp.focus({ direction = "down" }))

-- Switch workspaces with mainMod + [0-9]
hl.bind(mainMod .. " + P", hl.dsp.focus({ workspace = "previous" }))
hl.bind(mainMod .. " + 1", hl.dsp.focus({ workspace = "1" }))
hl.bind(mainMod .. " + 2", hl.dsp.focus({ workspace = "2" }))
hl.bind(mainMod .. " + 3", hl.dsp.focus({ workspace = "3" }))
hl.bind(mainMod .. " + 4", hl.dsp.focus({ workspace = "4" }))
hl.bind(mainMod .. " + 5", hl.dsp.focus({ workspace = "5" }))
hl.bind(mainMod .. " + 6", hl.dsp.focus({ workspace = "6" }))
hl.bind(mainMod .. " + 7", hl.dsp.focus({ workspace = "7" }))
hl.bind(mainMod .. " + 8", hl.dsp.focus({ workspace = "8" }))
hl.bind(mainMod .. " + 9", hl.dsp.focus({ workspace = "9" }))
hl.bind(mainMod .. " + 0", hl.dsp.focus({ workspace = "10" }))

-- Move focus with mainMod + arrow keys
hl.bind(mainMod .. " + SHIFT + left", hl.dsp.window.move({ direction = "left" }))
hl.bind(mainMod .. " + SHIFT + H", hl.dsp.window.move({ direction = "left" }))
hl.bind(mainMod .. " + SHIFT + right", hl.dsp.window.move({ direction = "right" }))
hl.bind(mainMod .. " + SHIFT + L", hl.dsp.window.move({ direction = "right" }))
hl.bind(mainMod .. " + SHIFT + up", hl.dsp.window.move({ direction = "up" }))
hl.bind(mainMod .. " + SHIFT + K", hl.dsp.window.move({ direction = "up" }))
hl.bind(mainMod .. " + SHIFT + down", hl.dsp.window.move({ direction = "down" }))
hl.bind(mainMod .. " + SHIFT + J", hl.dsp.window.move({ direction = "down" }))

-- Move active window to a workspace with mainMod + SHIFT + [0-9]
hl.bind(mainMod .. " + SHIFT + P", hl.dsp.workspace.swap_monitors({ monitor1 = "current", monitor2 = "+1" }))
hl.bind(mainMod .. " + SHIFT + 1", hl.dsp.window.move({ workspace = "1" }))
hl.bind(mainMod .. " + SHIFT + 2", hl.dsp.window.move({ workspace = "2" }))
hl.bind(mainMod .. " + SHIFT + 3", hl.dsp.window.move({ workspace = "3" }))
hl.bind(mainMod .. " + SHIFT + 4", hl.dsp.window.move({ workspace = "4" }))
hl.bind(mainMod .. " + SHIFT + 5", hl.dsp.window.move({ workspace = "5" }))
hl.bind(mainMod .. " + SHIFT + 6", hl.dsp.window.move({ workspace = "6" }))
hl.bind(mainMod .. " + SHIFT + 7", hl.dsp.window.move({ workspace = "7" }))
hl.bind(mainMod .. " + SHIFT + 8", hl.dsp.window.move({ workspace = "8" }))
hl.bind(mainMod .. " + SHIFT + 9", hl.dsp.window.move({ workspace = "9" }))
hl.bind(mainMod .. " + SHIFT + 0", hl.dsp.window.move({ workspace = "10" }))

-- Example special workspace (scratchpad)
hl.bind(mainMod .. " + S", hl.dsp.workspace.toggle_special("magic"))
hl.bind(mainMod .. " + SHIFT + S", hl.dsp.window.move({ workspace = "special:magic" }))

-- Scroll through existing workspaces with mainMod + scroll
hl.bind(mainMod .. " + mouse_down", hl.dsp.focus({ workspace = "e+1" }))
hl.bind(mainMod .. " + mouse_up", hl.dsp.focus({ workspace = "e-1" }))

-- Move/resize windows with mainMod + LMB/RMB and dragging
hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(), { mouse = true })
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

hl.gesture({ fingers = 3, direction = "horizontal", action = "workspace" })
