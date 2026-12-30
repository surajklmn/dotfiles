-- Window decorations: subtle rounding, flat unblurred surfaces, 2px gradient borders

local normal = { gaps_in = 4, gaps_out = 6, border_size = 2 }
local compact = { gaps_in = 0, gaps_out = 0, border_size = 1 }
local gapless = false

hl.config({
    general = {
        gaps_in = normal.gaps_in,
        gaps_out = normal.gaps_out,
        border_size = normal.border_size,
        resize_on_border = true,
        extend_border_grab_area = 3,
        allow_tearing = false,
        layout = "dwindle",
        col = {
            active_border = THEME_BORDER_ACTIVE,
            inactive_border = THEME_BORDER_INACTIVE,
        },
    },
    group = {
        col = {
            border_active = THEME_BORDER_ACTIVE,
            border_inactive = THEME_BORDER_INACTIVE,
        },
        groupbar = {
            font_size = 12,
            font_family = "monospace",
            font_weight_active = "ultraheavy",
            font_weight_inactive = "normal",
            indicator_height = 1,
            indicator_gap = 5,
            height = 22,
            gaps_in = 5,
            gaps_out = 0,
            text_color = THEME_GROUP_TEXT,
            text_color_inactive = THEME_GROUP_TEXT_INACTIVE,
            col = {
                active = THEME_GROUP_ACTIVE,
                inactive = THEME_GROUP_INACTIVE,
            },
            gradients = true,
            gradient_rounding = 6,
            gradient_round_only_edges = false,
        },
    },
    decoration = {
        rounding = 10,
        shadow = {
            enabled = false,
        },
        blur = {
            enabled = false,
        },
    },
})


-- Reset together with the normal spacing on config reload, without a cache file.
local function toggle_gaps()
    gapless = not gapless
    hl.config({ general = gapless and compact or normal })
end

return { toggle_gaps = toggle_gaps }
