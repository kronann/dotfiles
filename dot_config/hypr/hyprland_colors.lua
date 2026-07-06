-- Migré depuis hyprland/colors.conf
-- Chargé avant custom_general.lua : les col.active_border/inactive_border
-- définis ici sont donc réécrasés plus tard par custom_general.lua, comme
-- dans l'ancien .conf (ordre de source identique).

hl.config({
    general = {
        col = {
            active_border = "rgba(8c9199AA)",
            inactive_border = "rgba(42474eAA)",
        },
    },
    misc = {
        background_color = "rgba(101418FF)",
    },
})

-- NOTE: comme pour hyprexpo, la config du plugin hyprbars n'est pas dans les
-- stubs générés par le coeur de Hyprland (plugin tiers). À vérifier après le
-- premier reload : `hyprctl configerrors` + rendu visuel des barres de titre.
hl.config({
    plugin = {
        hyprbars = {
            -- Honestly idk if it works like css, but well, why not
            bar_text_font = "Rubik, Geist, AR One Sans, Reddit Sans, Inter, Roboto, Ubuntu, Noto Sans, sans-serif",
            bar_height = 30,
            bar_padding = 10,
            bar_button_padding = 5,
            bar_precedence_over_border = true,
            bar_part_of_window = true,

            bar_color = "rgba(101418FF)",
            col = {
                text = "rgba(e0e2e8FF)",
            },
        },
    },
})

-- example buttons (R -> L)
hl.plugin.hyprbars.add_button({ fg_color = "rgb(e0e2e8)", size = 13, icon = "󰖭", action = "hyprctl dispatch killactive" })
hl.plugin.hyprbars.add_button({ fg_color = "rgb(e0e2e8)", size = 13, icon = "󰖯", action = "hyprctl dispatch fullscreen 1" })
hl.plugin.hyprbars.add_button({ fg_color = "rgb(e0e2e8)", size = 13, icon = "󰖰", action = "hyprctl dispatch movetoworkspacesilent special" })

hl.window_rule({
    name = "pinned-border-color",
    match = { pin = true },
    border_color = "rgba(9dcbfbAA) rgba(9dcbfb77)",
})
