-- Overrides perso (repris de dotfiles feature/hyprland-lua, adaptes au Zephyrus G14 2026)
-- Charge en DERNIER par hyprland.lua : ces valeurs gagnent sur la base CachyOS.
-- Etape 1 : clavier, touchpad, ecran.

hl.config({
    input = {
        -- Clavier JIS + FR + ergol + US. Bascule : Alt+Shift
        -- (Super+Space est pris par le launcher Noctalia).
        kb_layout  = "jp,fr,fr(ergol),us",
        kb_variant = ",,,",
        kb_options = "grp:alt_shift_toggle",
        numlock_by_default = true,
        repeat_delay = 250,
        repeat_rate  = 35,

        follow_mouse = 1,
        off_window_axis_events = 2,

        touchpad = {
            natural_scroll = false,
            disable_while_typing = true,
            clickfinger_behavior = true,
            scroll_factor = 0.5,
        },
    },
    gestures = {
        workspace_swipe_invert = false, -- sens du swipe workspace (true = inverse)
        workspace_swipe_distance = 700,
        workspace_swipe_cancel_ratio = 0.2,
        workspace_swipe_min_speed_to_force = 5,
        workspace_swipe_direction_lock = true,
        workspace_swipe_direction_lock_threshold = 10,
        workspace_swipe_create_new = true,
    },
})

-- Look : bordure orange, gaps 2px (comme l'ancienne config)
hl.config({
    general = {
        gaps_in = 2,
        gaps_out = 2,
        border_size = 3,
        col = {
            active_border = "rgba(ff8800ff)",
            inactive_border = "rgba(595959aa)",
        },
    },
})

-- Super+N sur le workspace deja actif -> retour au workspace precedent
hl.config({ binds = { workspace_back_and_forth = true } })

-- Selection + clic milieu pour coller (CachyOS le desactive dans misc.lua)
hl.config({ misc = { middle_click_paste = true } })

-- 5 workspaces persistants (1-3 deja definis dans workspaces.lua)
hl.workspace_rule({ workspace = "4", monitor = MONITOR1, persistent = true })
hl.workspace_rule({ workspace = "5", monitor = MONITOR1, persistent = true })

-- Terminal deroulant (F12, facon guake) : workspace special "dropterm" qui lance
-- un kitty a sa creation ; la fenetre flotte en haut, pleine largeur, 50% hauteur.
hl.workspace_rule({ workspace = "special:dropterm", on_created_empty = "uwsm app -- kitty --class kitty-dropdown" })
hl.window_rule({
    name  = "kitty-dropdown",
    match = { class = "^(kitty-dropdown)$" },
    float = true,
    size  = { "monitor_w*0.98", "monitor_h*0.5" },
    move  = { "monitor_w*0.01", "monitor_h*0.03" },
})

-- Brave toujours sur le workspace 2
hl.window_rule({ name = "brave-workspace", match = { class = "^(brave-browser)$" }, workspace = "2" })

-- Ecran interne OLED 2880x1800@120, scale 1.875 (CachyOS mettait 2 en auto)
hl.monitor({ output = "eDP-1", mode = "2880x1800@120", position = "0x0", scale = 1.875 })
