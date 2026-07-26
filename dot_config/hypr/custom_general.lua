-- Migré depuis custom/general.conf

hl.monitor({ output = "DP-3",  mode = "3840x2160@144", position = "0x0",     scale = 1.25 })
hl.monitor({ output = "eDP-1", mode = "2880x1800@120",  position = "384x1728", scale = 1.25 }) -- 384 Y = 2160÷1.25 = 1728

hl.workspace_rule({ workspace = "2", monitor = "DP-2",  default = true })
hl.workspace_rule({ workspace = "1", monitor = "eDP-1", default = true })

hl.window_rule({
    name = "custom-steam-immediate",
    match = { class = "^(steam)$" },
    immediate = true,
})

hl.config({
    general = {
        gaps_in = 2,
        gaps_out = 2,
        border_size = 3,

        col = {
            -- Vert
            -- active_border = "rgba(00ff88ee)",
            -- Orange
            active_border = "rgba(ff8800ff)",
            -- active_border = { colors = {"rgba(6644ffff)", "rgba(00ccffff)"}, angle = 45 },
            inactive_border = "rgba(595959aa)",
        },
    },

    input = {
        kb_layout  = "jp,fr,fr(ergol),us",
        kb_variant = ",,,,",
        kb_options = "grp:win_space_toggle",
        numlock_by_default = true,
        repeat_delay = 250,
        repeat_rate = 35,

        follow_mouse = 1,
        off_window_axis_events = 2,
        sensitivity            = 0.5,

        touchpad = {
            natural_scroll = false,
            disable_while_typing = true,
            clickfinger_behavior = true,
            scroll_factor = 0.5,
        },
    },

    binds = {
        -- Super+N sur le workspace N déjà actif -> retour au workspace précédent
        workspace_back_and_forth = true,
    },
})
