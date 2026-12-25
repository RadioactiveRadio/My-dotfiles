-- Variables --
local terminal    = "kitty"
local fileManager = "nautilus"
local browser     = "zen-browser"
local ipc         = "noctalia msg "
-- 1. Shell
hl.bind("SUPER + SUPER_L", hl.dsp.exec_cmd(ipc .. "panel-toggle launcher"), { description = "Toggle launcher panel" })
hl.bind("SUPER + L", hl.dsp.exec_cmd(ipc .. "lockScreen lock"), { description = "Lock screen" })
hl.bind("SUPER + V", hl.dsp.exec_cmd(ipc .. "panel-toggle clipboard"), { description = "Toggle clipboard panel" })

-- 2. Media
hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd(ipc .. "volume-up"), { description = "Volume up" })
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd(ipc .. "volume-down"), { description = "Volume down" })
hl.bind("XF86AudioMute", hl.dsp.exec_cmd(ipc .. "volume-mute"), { description = "Toggle mute" })
hl.bind("XF86MonBrightnessUp", hl.dsp.exec_cmd(ipc .. "brightness-up"), { description = "Brightness up" })
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd(ipc .. "brightness-down"), { description = "Brightness down" })

-- 3. Utilities
hl.bind("SUPER + F1", hl.dsp.exec_cmd("qs -c noctalia-shell ipc call plugin:keybind-cheatsheet toggle"), { description = "Toggle keybind cheatsheet" })
hl.bind("SUPER + SHIFT + C", hl.dsp.exec_cmd("hyprpicker -a"), { description = "Color picker (copy to clipboard)" })

-- 4. Screenshot
hl.bind("SUPER + ALT + S", hl.dsp.exec_cmd(ipc .. "screenshot-region"), { description = "Screenshot region" })
hl.bind("PRINT", hl.dsp.exec_cmd(ipc .. "screenshot-fullscreen"), { description = "Screenshot fullscreen" })

-- 5. Kill / Restart
hl.bind("CTRL + SUPER + SHIFT + R", hl.dsp.exec_cmd("hyprctl kill"), { description = "Kill active window (hyprctl)" })
hl.bind("SUPER + SHIFT + R", hl.dsp.exec_cmd("hyprctl reload"), { description = "Reload config" })
hl.bind("CTRL + SUPER + ALT + R", hl.dsp.exec_cmd("killall noctalia; sleep 0.2; noctalia"), { description = "Restart noctalia" })

-- 6. Windows — Swap & Promote
hl.bind("SUPER + SHIFT + left", hl.dsp.layout("swapcol l"), { description = "Swap window left (column)" })
hl.bind("SUPER + SHIFT + right", hl.dsp.layout("swapcol r"), { description = "Swap window right (column)" })
hl.bind("SUPER + SHIFT + up", hl.dsp.window.swap { direction = "up" }, { description = "Swap window up" })
hl.bind("SUPER + SHIFT + down", hl.dsp.window.swap { direction = "down" }, { description = "Swap window down" })
hl.bind("SUPER + X", hl.dsp.layout("promote"), { description = "Promote window" })

-- 7. Windows — Close, Float, Fullscreen
hl.bind("SUPER + Q", hl.dsp.window.close("activewindow"), { description = "Close active window" })
hl.bind("CTRL + ALT + SPACE", function()
    hl.dispatch(hl.dsp.window.float({ action = "toggle" }))
end, { description = "Toggle floating" })
hl.bind("SUPER + F", hl.dsp.window.fullscreen({ mode = "maximized", action = "toggle" }), { description = "Toggle maximized" })
hl.bind("SUPER + ALT + F", hl.dsp.window.fullscreen({ mode = "fullscreen", action = "toggle" }), { description = "Toggle fullscreen" })

-- 8. Windows — Focus
hl.bind("ALT + TAB", hl.dsp.focus({ last = "last" }), { description = "Focus last window" })
hl.bind("SUPER + TAB", hl.dsp.focus({ direction = "right" }), { description = "Focus next window" })
hl.bind("SUPER + mouse_down", hl.dsp.layout("focus l"), { description = "Focus left (scroll)" })
hl.bind("SUPER + mouse_up", hl.dsp.layout("focus r"), { description = "Focus right (scroll)" })
hl.bind("SUPER + left", hl.dsp.layout("focus l"), { description = "Focus left" })
hl.bind("SUPER + right", hl.dsp.layout("focus r"), { description = "Focus right" })
hl.bind("SUPER + up", hl.dsp.workspace.toggle_special("special"), { description = "Toggle special workspace" })
hl.bind("SUPER + down", hl.dsp.workspace.toggle_special("special"), { description = "Toggle special workspace" })

-- 9. Windows — Mouse Drag & Resize
hl.bind("SUPER + mouse:272", hl.dsp.window.drag(), { mouse = true, description = "Drag window (mouse)" })
hl.bind("SUPER + mouse:273", hl.dsp.window.resize(), { mouse = true, description = "Resize window (mouse)" })

-- 10. Workspaces — Navigate
hl.bind("SUPER + CTRL + left", hl.dsp.focus { workspace = "e-1" }, { description = "Previous workspace" })
hl.bind("SUPER + CTRL + right", hl.dsp.focus { workspace = "e+1" }, { description = "Next workspace" })
hl.bind("SUPER + CTRL + mouse_up", hl.dsp.focus({ workspace = "e+1" }), { description = "Next workspace (scroll)" })
hl.bind("SUPER + CTRL + mouse_down", hl.dsp.focus({ workspace = "e-1" }), { description = "Previous workspace (scroll)" })

-- 11. Workspaces — Switch & Move (1-5)
for i = 1, 5 do
    local key = i % 6
    hl.bind("SUPER + " .. key, hl.dsp.focus({ workspace = i }), { description = "Focus workspace " .. i })
    hl.bind("SUPER + SHIFT + " .. key, hl.dsp.window.move({ workspace = i }), { description = "Move window to workspace " .. i })
end

-- 12. Applications
hl.bind("SUPER + W", hl.dsp.exec_cmd(browser), { description = "Open browser" })
hl.bind("SUPER + E", hl.dsp.exec_cmd(fileManager), { description = "Open file manager" })
hl.bind("SUPER + T", hl.dsp.exec_cmd(terminal), { description = "Open terminal" })

-- 13. Special Workspaces (Scratchpads)
hl.bind("SUPER + S", hl.dsp.workspace.toggle_special("special"), { description = "Toggle special scratchpad" })
hl.bind("SUPER + SHIFT + S", hl.dsp.window.move({ workspace = "special:special" }), { description = "Move window to special scratchpad" })
hl.bind("SUPER + C", hl.dsp.workspace.toggle_special("communication"), { description = "Toggle communication scratchpad" })
hl.bind("SUPER + M", hl.dsp.workspace.toggle_special("music"), { description = "Toggle music scratchpad" })
hl.bind("SUPER + K", hl.dsp.workspace.toggle_special("keepAss"), { description = "Toggle keepAss scratchpad" })
hl.bind("CTRL + SHIFT + ESCAPE", hl.dsp.workspace.toggle_special("sysmon"), { description = "Toggle system monitor scratchpad" })
