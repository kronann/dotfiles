-- Migré depuis custom/general.conf

-- Match par description plutôt que par nom de port (DP-2/DP-3/...) : le nom
-- change selon le câble/hub utilisé, la description du moniteur non.
local externalMonitor = "desc:Beihai Century Joint Innovation Technology Co.Ltd P2710V MAX"

hl.monitor({ output = externalMonitor, mode = "3840x2160@144", position = "0x0",     scale = 1.25 })
hl.monitor({ output = "eDP-1",         mode = "2880x1800@120", position = "576x1728", scale = 1.5 }) -- X = (3072 - 2880/1.5)/2 = 576, Y = 2160÷1.25 = 1728

-- Écran externe : workspaces 4 et 5 uniquement, tout le reste reste sur le laptop.
-- Va jusqu'à 20 (pas juste 10) car les binds/gestes de navigation relative
-- (molette, Page_Up/Down, swipe 3 doigts -> workspace "+1"/"-1") appellent
-- Hyprland directement et peuvent créer un workspace 11+ si on dépasse 10,
-- sans passer par workspace_action.sh ni par ces règles.
for i = 1, 20 do
    local ws = tostring(i)
    if i == 4 or i == 5 then
        hl.workspace_rule({ workspace = ws, monitor = externalMonitor, default = (i == 4) })
    else
        hl.workspace_rule({ workspace = ws, monitor = "eDP-1", default = (i == 1) })
    end
end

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
