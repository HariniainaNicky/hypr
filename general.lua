hl.config({
    general = {
        gaps_in = 3,
        gaps_out = 3,
        border_size = 0,
        resize_on_border = false,
        allow_tearing = false,
        layout = "dwindle",
    }
})

hl.monitor({ output = "HDMI-A-2", mirror = "eDP-1" })
