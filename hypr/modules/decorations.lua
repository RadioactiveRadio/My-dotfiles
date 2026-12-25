hl.config({
    general = {
        border_size = 1,
        --Gaps
        gaps_in = 10,
        gaps_out = 20,
    },

    decoration = {
        -- Rounding --
        rounding = 20,
        rounding_power = 4.0,

        -- Opacity --
        active_opacity = 0.85,
        inactive_opacity = 0.8,
        fullscreen_opacity = 1.0,

        -- Dimming --
        dim_modal = true,
        dim_inactive = true,
        dim_strength = 0.8,
        dim_special = 0.4,

        -- Blur --
        blur = {
            enabled = true,
            size = 3,
            passes = 3,
            new_optimizations = true,
            variant = frost,
            noise = 0.2,
            vibrancy = 15
        },
        -- Motion Blur --
        motion_blur = {
            enabled = true,
            samples = 7
        },
        -- Shadow --
        shadow = {
              enabled = true,
              range = 4,
              render_power = 3,
              color = 0xee1a1a1a,
            },
    }
})
