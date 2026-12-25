hl.on("hyprland.start", function()
    -- Start your desktop shell
    hl.exec_cmd("noctalia")

    -- Background daemons
    hl.exec_cmd("syncthing serve --no-browser")
    hl.exec_cmd("otd-daemon")
    hl.exec_cmd("systemctl --user start hyprpolkitagent")
    hl.exec_cmd("flatpak run com.stremio.Service")
    hl.exec_cmd("jamesdsp -t")

    -- Trash management
    hl.exec_cmd("trash-empty 30")
end)
