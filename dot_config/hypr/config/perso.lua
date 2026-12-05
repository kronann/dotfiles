-- Overrides perso (repris de dotfiles feature/hyprland-lua, adaptes au Zephyrus G14 2026)
-- Charge en DERNIER par hyprland.lua : ces valeurs gagnent sur la base CachyOS.
-- Etape 1 : clavier, touchpad, ecran.

hl.config({
    input = {
        -- Clavier JIS + FR + ergol + US. Bascule : Alt+Space (binds.lua)
        -- (Super+Space est pris par le launcher Noctalia).
        kb_layout  = "jp,fr,fr(ergol),us",
        kb_variant = ",,,",
        kb_options = "",
        numlock_by_default = true,
        repeat_delay = 250,
        repeat_rate  = 35,

        follow_mouse = 1,
        sensitivity = 0.5,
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

-- Ecran externe reconnu par sa description : le nom du port change selon le cable/hub
local externe = "desc:Beihai Century Joint Innovation Technology Co.Ltd P2710V MAX"

-- Workspaces 1-3 sur le portable, 4-5 sur l'externe
for i = 1, 5 do
    hl.workspace_rule({ workspace = tostring(i), monitor = i <= 3 and "eDP-1" or externe, default = i == 1 or i == 4, persistent = true })
end

-- Brave toujours sur le workspace 2
hl.window_rule({ name = "brave-workspace", match = { class = "^(brave-browser)$" }, workspace = "2" })

-- Brave : defilement touchpad ralenti (bug de scroll) ; les autres applis gardent scroll_factor
hl.window_rule({ name = "brave-scroll", match = { class = "^(brave-browser)$" }, scroll_touchpad = 0.1 })
-- Brave toujours opaque, comme Firefox dans windowrules.lua (CachyOS met les fenetres a 95 %)
hl.window_rule({ name = "brave-opaque", match = { class = "^(brave-browser)$" }, opacity = "1.0 override" })

-- Ecran interne OLED 2880x1800@120, scale 1.875 (CachyOS mettait 2 en auto)
-- place sous l'externe, centre : x = (3840/1.25 - 2880/1.875) / 2, y = 2160/1.25
hl.monitor({ output = "eDP-1", mode = "2880x1800@120", position = "768x1728", scale = 1.875 })
hl.monitor({ output = externe, mode = "3840x2160@144", position = "0x0", scale = 1.25 })
