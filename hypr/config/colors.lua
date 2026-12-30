-- Use Rosé Pine while Noctalia is starting or its color template is disabled.
return function(palette)
    local c = palette or {
        primary = "rgb(ebbcba)",
        secondary = "rgb(9ccfd8)",
        surface = "rgb(191724)",
        on_surface = "rgb(e0def4)",
        on_secondary = "rgb(191724)",
    }
    THEME_ACCENT = c.primary
    THEME_BORDER_ACTIVE = { colors = { c.primary, c.secondary }, angle = 45 }
    THEME_BORDER_INACTIVE = { colors = { c.surface }, angle = 0 }
    THEME_GROUP_ACTIVE = c.secondary
    THEME_GROUP_INACTIVE = c.surface
    THEME_GROUP_TEXT = c.on_secondary
    THEME_GROUP_TEXT_INACTIVE = c.on_surface
end
