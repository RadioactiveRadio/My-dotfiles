-- Curves --
hl.curve("rubber", { type = "spring", mass = 0.6, stiffness = 200, dampening = 15 })
hl.curve("easeOutExpo", { type = "bezier", points = { { 0.16, 1 }, { 0.3, 1 } } })

-- Animations --
hl.animation({ leaf = "windowsIn", enabled = true, speed = 6, spring = "rubber", style = "slide right" })
hl.animation({ leaf = "windowsOut", enabled = true, speed = 6, spring = "rubber", style = "slide up" })
hl.animation({ leaf = "windowsMove", enabled = true, speed = 5, spring = "rubber", style = "slide" })
hl.animation({ leaf = "specialWorkspace", enabled = true, speed = 15, bezier = "easeOutExpo", style = "fade" })
hl.animation({ leaf = "workspaces", enabled = true, speed = 7, bezier = "easeOutExpo", style = "slide" })
