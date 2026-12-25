--Window Rules--
hl.window_rule({ match = { class = "PureRef" }, float = true })
hl.window_rule({ match = { class = "org.keepassxc.KeePassXC" }, float = true })
hl.window_rule({ match = { class = "hyprpolkitagent" }, float = true })
hl.window_rule({ match = { class = "peazip" }, float = true })
hl.window_rule({ match = { class = "pavucontrol" }, float = true })
hl.window_rule({ match = { class = "dev.noctalia.Noctalia" }, float = true, size = { 1080, 635 } })
hl.window_rule({ match = { class = "kitty"}, scrolling_width = 0.65})

-- Layer Rules --
hl.layer_rule({
  name = "noctalia",
  match = {
    namespace = "^noctalia-(bar-.+|notification|dock|panel|attached-panel|osd|window-switcher)$",
  },
  no_anim = true,
  ignore_alpha = 0.5,
  xray = true,
  blur = true,
  blur_popups = true,
})

-- Idle Inhibit --
hl.window_rule({ match = { class = "(?i).*wine.*|(?i).*bottles.*|(?i).*proton.*|^steam_app_.*$" }, idle_inhibit = "focus" })

-- Opaque --
hl.window_rule({ match = { class = "krita" }, opaque = true })
hl.window_rule({ match = { class = "Affinity.exe" }, opaque = true })
hl.window_rule({ match = { class = "blender" }, opaque = true })
hl.window_rule({ match = { class = "inkscape" }, opaque = true })

-- Special Workspace Apps --
hl.workspace_rule({ workspace = "special:sysmon", on_created_empty = "kitty -e btop" })
hl.window_rule({ match = { class = "equibop" }, workspace = "special:communication" })
hl.window_rule({ match = { class = "com.github.neithern.g4music" }, workspace = "special:music" })
hl.workspace_rule({workspace = "special:music" , on_created_empty = "g4music" })
hl.workspace_rule({workspace = "special:keepAss" , on_created_empty = "keepassxc" })
