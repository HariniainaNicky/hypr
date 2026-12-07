hl.window_rule({
    name = "float-all",
    match = { class = ".*" },
    float = true,
})

hl.window_rule({
    name = "suppress-maximize-events",
    match = { class = ".*" },
    suppress_event = "maximize",
})

hl.window_rule({
    name = "fix-xwayland-drags",
    match = { class = "^$", title = "^$", xwayland = true, float = true, fullscreen = false, pin = false },
    no_focus = true,
})

hl.window_rule({
    name = "move-hyprland-run",
    match = { class = "hyprland-run" },
    move = { 20, "monitor_h-120" },
    float = true,
})

hl.window_rule({
    name = "opacity-terminals",
    match = { class = "kitty|Alacritty" },
    opacity = 1.0,
})

hl.window_rule({
    name = "opacity-filemanager",
    match = { class = "Thunar|Nautilus|org\\.kde\\.dolphin|pcmanfm" },
    opacity = 0.80,
})


hl.window_rule({
    name = "opacity-obsidian",
    match = { class = "obsidian" },
    opacity = 0.90,
})

hl.window_rule({
    name = "rmpc-float",
    match = { class = "rmpc" },
    fullscreen = true,
    opacity = 0.90,
})

hl.window_rule({
    name = "opacity-floating",
    match = { float = true },
    opacity = 0.92,
})
