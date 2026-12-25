hl.on("hyprland.start", function()
    -- Start your desktop shell
    hl.exec_cmd("noctalia")

    -- Background daemons
    hl.exec_cmd("syncthing serve --no-browser")
    hl.exec_cmd("otd-daemon")
    hl.exec_cmd("systemctl --user start hyprpolkitagent")
    hl.exec_cmd("flatpak run com.stremio.Service")
    hl.exec_cmd("jamesdsp -t")
    hl.exec_cmd("espanso service start")
    hl.exec_cmd("xwayland-satellite")
    hl.exec_cmd("wl-paste --type text --watch cliphist store")
    hl.exec_cmd("wl-paste --type image --watch cliphist store")

    -- Trash management
    hl.exec_cmd("trash-empty 30")
end)
