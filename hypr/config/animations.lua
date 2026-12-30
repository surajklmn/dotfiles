-- Fade without moving windows or delaying workspace switches.
hl.curve("settle", { type = "bezier", points = { { 0.22, 0.8 }, { 0.25, 1.0 } } })
hl.curve("leave",  { type = "bezier", points = { { 0.4, 0.0 }, { 0.8, 0.8 } } })

hl.animation({ leaf = "global", enabled = true, speed = 1.4, bezier = "settle" })
hl.animation({ leaf = "windows", enabled = false })
hl.animation({ leaf = "fade", enabled = true, speed = 1.2, bezier = "settle" })
hl.animation({ leaf = "fadeIn", enabled = true, speed = 1.3, bezier = "settle" })
hl.animation({ leaf = "fadeOut", enabled = true, speed = 0.9, bezier = "leave" })
hl.animation({ leaf = "layers", enabled = false })
hl.animation({ leaf = "layersIn", enabled = true, speed = 1.2, bezier = "settle", style = "fade" })
hl.animation({ leaf = "layersOut", enabled = true, speed = 0.9, bezier = "leave", style = "fade" })
hl.animation({ leaf = "workspaces", enabled = false })
hl.animation({ leaf = "border", enabled = false })
