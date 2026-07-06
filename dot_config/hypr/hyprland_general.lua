-- Migré depuis hyprland/general.conf

------------------
---- MONITORS ----
------------------
-- monitor=,addreserved, 0, 0, 0, 0 -- Custom reserved area (désactivé dans l'original)
-- HDMI port: mirror display. To see device name, use `hyprctl monitors`
-- monitor=HDMI-A-1,1920x1080@60,1920x0,1,mirror,eDP-1 (désactivé dans l'original)
hl.monitor({
    output   = "",
    mode     = "preferred",
    position = "auto",
    scale    = 1,
    transform = 0,
})

--------------------
---- GESTURES ------
--------------------
hl.gesture({ fingers = 3, direction = "horizontal", action = "workspace" })

hl.config({
    gestures = {
        -- workspace_swipe = true, -- désactivé dans l'original
        workspace_swipe_invert = false,
        workspace_swipe_distance = 700,
        -- workspace_swipe_fingers = 3, -- désactivé dans l'original
        -- workspace_swipe_min_fingers = true, -- désactivé dans l'original
        workspace_swipe_cancel_ratio = 0.2,
        workspace_swipe_min_speed_to_force = 5,
        workspace_swipe_direction_lock = true,
        workspace_swipe_direction_lock_threshold = 10,
        workspace_swipe_create_new = true,
    },
})

-----------------------
---- LOOK AND FEEL ----
-----------------------
hl.config({
    general = {
        gaps_in = 2,
        gaps_out = 5,
        gaps_workspaces = 50,

        border_size = 1,
        col = {
            active_border = "rgba(0DB7D4FF)",
            inactive_border = "rgba(31313600)",
        },
        resize_on_border = true,

        no_focus_fallback = true,

        allow_tearing = true, -- This just allows the `immediate` window rule to work

        snap = {
            enabled = true,
        },
    },

    dwindle = {
        preserve_split = true,
        smart_split = false,
        smart_resizing = false,
        -- precise_mouse_move = true, -- désactivé dans l'original
    },

    decoration = {
        rounding = 18,

        blur = {
            enabled = true,
            xray = true,
            special = true,
            new_optimizations = true,
            size = 14,
            passes = 3,
            brightness = 1,
            noise = 0.01,
            contrast = 1,
            popups = true,
            popups_ignorealpha = 0.6,
            input_methods = true,
            input_methods_ignorealpha = 0.8,
        },

        shadow = {
            enabled = true,
            -- ignore_window = true, -- désactivé dans l'original
            range = 30,
            offset = "0 2",
            render_power = 4,
            color = "rgba(00000010)",
        },

        -- Dim
        dim_inactive = true,
        dim_strength = 0.025,
        dim_special = 0.07,
    },
})

-- Curves
hl.curve("expressiveFastSpatial",    { type = "bezier", points = { {0.42, 1.67}, {0.21, 0.90} } })
hl.curve("expressiveSlowSpatial",    { type = "bezier", points = { {0.39, 1.29}, {0.35, 0.98} } })
hl.curve("expressiveDefaultSpatial", { type = "bezier", points = { {0.38, 1.21}, {0.22, 1.00} } })
hl.curve("emphasizedDecel",          { type = "bezier", points = { {0.05, 0.7},  {0.1, 1} } })
hl.curve("emphasizedAccel",          { type = "bezier", points = { {0.3, 0},     {0.8, 0.15} } })
hl.curve("standardDecel",            { type = "bezier", points = { {0, 0},       {0, 1} } })
hl.curve("menu_decel",               { type = "bezier", points = { {0.1, 1},     {0, 1} } })
hl.curve("menu_accel",               { type = "bezier", points = { {0.52, 0.03}, {0.72, 0.08} } })

hl.config({ animations = { enabled = true } })

-- windows
hl.animation({ leaf = "windowsIn",           enabled = true, speed = 3,   bezier = "emphasizedDecel", style = "popin 80%" })
hl.animation({ leaf = "windowsOut",          enabled = true, speed = 2,   bezier = "emphasizedDecel", style = "popin 90%" })
hl.animation({ leaf = "windowsMove",         enabled = true, speed = 3,   bezier = "emphasizedDecel", style = "slide" })
hl.animation({ leaf = "border",              enabled = true, speed = 10,  bezier = "emphasizedDecel" })
-- layers
hl.animation({ leaf = "layersIn",            enabled = true, speed = 2.7, bezier = "emphasizedDecel", style = "popin 93%" })
hl.animation({ leaf = "layersOut",           enabled = true, speed = 2.4, bezier = "menu_accel",       style = "popin 94%" })
-- fade
hl.animation({ leaf = "fadeLayersIn",        enabled = true, speed = 0.5, bezier = "menu_decel" })
hl.animation({ leaf = "fadeLayersOut",       enabled = true, speed = 2.7, bezier = "menu_accel" })
-- workspaces
hl.animation({ leaf = "workspaces",          enabled = true, speed = 7,   bezier = "menu_decel",       style = "slide" })
-- specialWorkspace
hl.animation({ leaf = "specialWorkspaceIn",  enabled = true, speed = 2.8, bezier = "emphasizedDecel",  style = "slidevert" })
hl.animation({ leaf = "specialWorkspaceOut", enabled = true, speed = 1.2, bezier = "emphasizedAccel",  style = "slidevert" })

hl.config({
    input = {
        kb_layout  = "jp,fr,fr(ergol),us",
        kb_variant = ",,,,",
        kb_options = "grp:win_space_toggle",
        numlock_by_default = true,
        repeat_delay = 250,
        repeat_rate = 35,

        follow_mouse = 1,
        off_window_axis_events = 2,

        touchpad = {
            natural_scroll = false,
            disable_while_typing = true,
            clickfinger_behavior = true,
            scroll_factor = 0.5,
        },
    },

    misc = {
        disable_hyprland_logo = true,
        disable_splash_rendering = true,
        -- vfr = 1, -- désactivé dans l'original
        vrr = 1,
        mouse_move_enables_dpms = true,
        key_press_enables_dpms = true,
        animate_manual_resizes = false,
        animate_mouse_windowdragging = false,
        enable_swallow = false,
        swallow_regex = [[(foot|kitty|allacritty|Alacritty)]],
        -- new_window_takes_over_fullscreen = 2, -- désactivé dans l'original
        allow_session_lock_restore = true,
        session_lock_xray = true,
        initial_workspace_tracking = false,
        focus_on_activate = true,
    },

    binds = {
        scroll_event_delay = 0,
        hide_special_on_workspace_change = true,
    },

    cursor = {
        zoom_factor = 1,
        zoom_rigid = false,
    },
})

-- Overview
-- NOTE: comme pour hyprbars (voir hyprland_colors.lua), on protège la config
-- du plugin hyprexpo avec un garde-fou : testé en instance imbriquée sans le
-- plugin chargé, hl.config() se contente d'un warning "unknown config key"
-- (contrairement à hl.plugin.X.method() qui plante), mais autant rester
-- cohérent et éviter le bruit dans `hyprctl configerrors` si le plugin
-- n'est pas encore chargé au moment du parsing.
if hl.plugin.hyprexpo then
    hl.config({
        plugin = {
            hyprexpo = {
                columns = 3,
                gap_size = 5,
                bg_col = "rgb(000000)",
                workspace_method = "first 1", -- [center/first] [workspace] e.g. first 1 or center m+1

                enable_gesture = false, -- laptop touchpad, 4 fingers
                -- gesture_distance = 300, -- désactivé dans l'original
                -- gesture_positive = false, -- désactivé dans l'original
            },
        },
    })
end
