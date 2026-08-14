hl.monitor({
    output   = "DP-3",
    mode     = "1920x1080@165",
    position = "auto",
    scale    = 1,
})

hl.monitor({
    output   = "eDP-1",
    mode     = "1920x1200@120",
    position = "auto",
    scale    = 1,
})

hl.monitor({
    output   = "HDMI-A-1",
    mode     = "4096x2160@59.94",
    position = "4096x0",
    scale    = 1,
})

hl.monitor({
    output   = "DP-2",
    mode     = "3840x1080@119.97",
    position = "-3840x0",
    scale    = 1,
})

-- Reduce / disable animations
hl.config({
    animations = {
        enabled = false,   -- full off
        -- or keep them on but faster/simpler:
        -- enabled = true,
    },
})
