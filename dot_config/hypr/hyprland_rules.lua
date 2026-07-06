-- Migré depuis hyprland/rules.conf
-- Chaque ancienne ligne `windowrulev2` / `layerrule` devient un appel
-- hl.window_rule() / hl.layer_rule() distinct, dans le même ordre, pour
-- rester fidèle à l'original (y compris les redondances déjà présentes).

-- ######## Window rules ########

-- Uncomment to apply global transparency to all windows:
-- hl.window_rule({ match = { class = ".*" }, opacity = "0.89 override 0.89 override" })

-- Disable blur for xwayland context menus
hl.window_rule({ name = "xwayland-context-menu-noblur", match = { class = "^()$", title = "^()$" }, no_blur = true })
-- hl.window_rule({ match = { xwayland = true }, no_blur = true })

-- Floating
hl.window_rule({ name = "float-blueberry",       match = { class = [[^(blueberry\.py)$]] }, float = true })
hl.window_rule({ name = "float-guifetch",        match = { class = "^(guifetch)$" }, float = true }) -- FlafyDev/guifetch
hl.window_rule({ name = "float-pavucontrol",     match = { class = "^(pavucontrol)$" }, float = true })
hl.window_rule({ name = "size-pavucontrol",      match = { class = "^(pavucontrol)$" }, size = "45% 45%" })
hl.window_rule({ name = "center-pavucontrol",    match = { class = "^(pavucontrol)$" }, center = true })
hl.window_rule({ name = "float-pulseaudio",      match = { class = "^(org.pulseaudio.pavucontrol)$" }, float = true })
hl.window_rule({ name = "size-pulseaudio",       match = { class = "^(org.pulseaudio.pavucontrol)$" }, size = "45% 45%" })
hl.window_rule({ name = "center-pulseaudio",     match = { class = "^(org.pulseaudio.pavucontrol)$" }, center = true })
hl.window_rule({ name = "float-nm-editor",       match = { class = "^(nm-connection-editor)$" }, float = true })
hl.window_rule({ name = "size-nm-editor",        match = { class = "^(nm-connection-editor)$" }, size = "45% 45%" })
hl.window_rule({ name = "center-nm-editor",      match = { class = "^(nm-connection-editor)$" }, center = true })
hl.window_rule({ name = "float-plasmawindowed",  match = { class = ".*plasmawindowed.*" }, float = true })
hl.window_rule({ name = "float-kcm",             match = { class = "kcm_.*" }, float = true })
hl.window_rule({ name = "float-bluedevilwizard", match = { class = ".*bluedevilwizard" }, float = true })
hl.window_rule({ name = "float-welcome-title",   match = { title = ".*Welcome" }, float = true })
hl.window_rule({ name = "float-ii-settings",     match = { title = "^(illogical-impulse Settings)$" }, float = true })
hl.window_rule({ name = "float-kde-portal",      match = { class = "org.freedesktop.impl.portal.desktop.kde" }, float = true })
hl.window_rule({ name = "float-zotero",          match = { class = "^(Zotero)$" }, float = true })
hl.window_rule({ name = "size-zotero",           match = { class = "^(Zotero)$" }, size = "45% 45%" })

-- Move
-- kde-material-you-colors spawns a window when changing dark/light theme. This is to make sure it doesn't interfere at all.
hl.window_rule({ name = "float-plasma-changeicons",  match = { class = "^(plasma-changeicons)$" }, float = true })
hl.window_rule({ name = "noinitfocus-plasma-changeicons", match = { class = "^(plasma-changeicons)$" }, no_initial_focus = true })
hl.window_rule({ name = "move-plasma-changeicons",   match = { class = "^(plasma-changeicons)$" }, move = "999999 999999" })
-- stupid dolphin copy
hl.window_rule({ name = "move-dolphin-copy", match = { title = "^(Copying — Dolphin)$" }, move = "40 80" })

-- Tiling
hl.window_rule({ name = "tile-warp", match = { class = [[^dev\.warp\.Warp$]] }, tile = true })

-- Picture-in-Picture
local pipTitle = [[^([Pp]icture[-\s]?[Ii]n[-\s]?[Pp]icture)(.*)$]]
hl.window_rule({ name = "pip-float",   match = { title = pipTitle }, float = true })
hl.window_rule({ name = "pip-aspect",  match = { title = pipTitle }, keep_aspect_ratio = true })
hl.window_rule({ name = "pip-move",   match = { title = pipTitle }, move = "73% 72%" })
hl.window_rule({ name = "pip-size",   match = { title = pipTitle }, size = "25% 25%" })
hl.window_rule({ name = "pip-float2", match = { title = pipTitle }, float = true })
hl.window_rule({ name = "pip-pin",    match = { title = pipTitle }, pin = true })

-- Dialog windows – float+center these windows.
local dialogTitles = {
    "^(Open File)(.*)$",
    "^(Select a File)(.*)$",
    "^(Choose wallpaper)(.*)$",
    "^(Open Folder)(.*)$",
    "^(Save As)(.*)$",
    "^(Library)(.*)$",
    "^(File Upload)(.*)$",
    "^(.*)(wants to save)$",
    "^(.*)(wants to open)$",
}
for i, titlePattern in ipairs(dialogTitles) do
    hl.window_rule({ name = "dialog-center-" .. i, match = { title = titlePattern }, center = true })
end
for i, titlePattern in ipairs(dialogTitles) do
    hl.window_rule({ name = "dialog-float-" .. i, match = { title = titlePattern }, float = true })
end

-- --- Tearing ---
hl.window_rule({ name = "tearing-exe",   match = { title = [[.*\.exe]] }, immediate = true })
hl.window_rule({ name = "tearing-mc",    match = { title = ".*minecraft.*" }, immediate = true })
hl.window_rule({ name = "tearing-steam", match = { class = "^(steam_app).*" }, immediate = true })

-- No shadow for tiled windows (matches windows that are not floating).
hl.window_rule({ name = "noshadow-tiled", match = { float = false }, no_shadow = true })

-- ######## Workspace rules ########
hl.workspace_rule({ workspace = "special:special", gaps_out = 30 })

-- ######## Layer rules ########
hl.layer_rule({ name = "global-xray", match = { namespace = ".*" }, xray = true })
-- hl.layer_rule({ match = { namespace = ".*" }, no_anim = true })
hl.layer_rule({ name = "noanim-walker",     match = { namespace = "walker" }, no_anim = true })
hl.layer_rule({ name = "noanim-selection",  match = { namespace = "selection" }, no_anim = true })
hl.layer_rule({ name = "noanim-overview",   match = { namespace = "overview" }, no_anim = true })
hl.layer_rule({ name = "noanim-anyrun",     match = { namespace = "anyrun" }, no_anim = true })
hl.layer_rule({ name = "noanim-indicator",  match = { namespace = "indicator.*" }, no_anim = true })
hl.layer_rule({ name = "noanim-osk",        match = { namespace = "osk" }, no_anim = true })
hl.layer_rule({ name = "noanim-hyprpicker", match = { namespace = "hyprpicker" }, no_anim = true })

hl.layer_rule({ name = "noanim-noanim",       match = { namespace = "noanim" }, no_anim = true })
hl.layer_rule({ name = "blur-gtk-layer-shell", match = { namespace = "gtk-layer-shell" }, blur = true })
hl.layer_rule({ name = "ignorezero-gtk-layer-shell", match = { namespace = "gtk-layer-shell" }, ignore_alpha = 0 })
hl.layer_rule({ name = "blur-launcher",       match = { namespace = "launcher" }, blur = true })
hl.layer_rule({ name = "ignorealpha-launcher", match = { namespace = "launcher" }, ignore_alpha = 0.5 })
hl.layer_rule({ name = "blur-notifications",  match = { namespace = "notifications" }, blur = true })
hl.layer_rule({ name = "ignorealpha-notifications", match = { namespace = "notifications" }, ignore_alpha = 0.69 })
hl.layer_rule({ name = "blur-logout-dialog",  match = { namespace = "logout_dialog" }, blur = true }) -- wlogout

-- ags
hl.layer_rule({ name = "ags-slide-left",  match = { namespace = "sideleft.*" }, animation = "slide left" })
hl.layer_rule({ name = "ags-slide-right", match = { namespace = "sideright.*" }, animation = "slide right" })
hl.layer_rule({ name = "ags-blur-session",    match = { namespace = "session[0-9]*" }, blur = true })
hl.layer_rule({ name = "ags-blur-bar",        match = { namespace = "bar[0-9]*" }, blur = true })
hl.layer_rule({ name = "ags-alpha-bar",       match = { namespace = "bar[0-9]*" }, ignore_alpha = 0.6 })
hl.layer_rule({ name = "ags-blur-barcorner",  match = { namespace = "barcorner.*" }, blur = true })
hl.layer_rule({ name = "ags-alpha-barcorner", match = { namespace = "barcorner.*" }, ignore_alpha = 0.6 })
hl.layer_rule({ name = "ags-blur-dock",       match = { namespace = "dock[0-9]*" }, blur = true })
hl.layer_rule({ name = "ags-alpha-dock",      match = { namespace = "dock[0-9]*" }, ignore_alpha = 0.6 })
hl.layer_rule({ name = "ags-blur-indicator",  match = { namespace = "indicator.*" }, blur = true })
hl.layer_rule({ name = "ags-alpha-indicator", match = { namespace = "indicator.*" }, ignore_alpha = 0.6 })
hl.layer_rule({ name = "ags-blur-overview",   match = { namespace = "overview[0-9]*" }, blur = true })
hl.layer_rule({ name = "ags-alpha-overview",  match = { namespace = "overview[0-9]*" }, ignore_alpha = 0.6 })
hl.layer_rule({ name = "ags-blur-cheatsheet", match = { namespace = "cheatsheet[0-9]*" }, blur = true })
hl.layer_rule({ name = "ags-alpha-cheatsheet", match = { namespace = "cheatsheet[0-9]*" }, ignore_alpha = 0.6 })
hl.layer_rule({ name = "ags-blur-sideright",  match = { namespace = "sideright[0-9]*" }, blur = true })
hl.layer_rule({ name = "ags-alpha-sideright", match = { namespace = "sideright[0-9]*" }, ignore_alpha = 0.6 })
hl.layer_rule({ name = "ags-blur-sideleft",   match = { namespace = "sideleft[0-9]*" }, blur = true })
hl.layer_rule({ name = "ags-alpha-sideleft",  match = { namespace = "sideleft[0-9]*" }, ignore_alpha = 0.6 })
hl.layer_rule({ name = "ags-blur-indicator2",  match = { namespace = "indicator.*" }, blur = true })
hl.layer_rule({ name = "ags-alpha-indicator2", match = { namespace = "indicator.*" }, ignore_alpha = 0.6 })
hl.layer_rule({ name = "ags-blur-osk",        match = { namespace = "osk[0-9]*" }, blur = true })
hl.layer_rule({ name = "ags-alpha-osk",       match = { namespace = "osk[0-9]*" }, ignore_alpha = 0.6 })

-- Quickshell
hl.layer_rule({ name = "qs-blurpopups",  match = { namespace = "quickshell:.*" }, blur_popups = true })
hl.layer_rule({ name = "qs-blur",        match = { namespace = "quickshell:.*" }, blur = true })
hl.layer_rule({ name = "qs-alpha",       match = { namespace = "quickshell:.*" }, ignore_alpha = 0.79 })
hl.layer_rule({ name = "qs-anim-bar",    match = { namespace = "quickshell:bar" }, animation = "slide" })
hl.layer_rule({ name = "qs-anim-vbar",   match = { namespace = "quickshell:verticalBar" }, animation = "slide" })
hl.layer_rule({ name = "qs-anim-corners", match = { namespace = "quickshell:screenCorners" }, animation = "fade" })
hl.layer_rule({ name = "qs-anim-sidebar-r", match = { namespace = "quickshell:sidebarRight" }, animation = "slide right" })
hl.layer_rule({ name = "qs-anim-sidebar-l", match = { namespace = "quickshell:sidebarLeft" }, animation = "slide left" })
hl.layer_rule({ name = "qs-anim-osk",    match = { namespace = "quickshell:osk" }, animation = "slide bottom" })
hl.layer_rule({ name = "qs-anim-dock",   match = { namespace = "quickshell:dock" }, animation = "slide bottom" })
hl.layer_rule({ name = "qs-blur-session", match = { namespace = "quickshell:session" }, blur = true })
hl.layer_rule({ name = "qs-noanim-session", match = { namespace = "quickshell:session" }, no_anim = true })
hl.layer_rule({ name = "qs-alpha-session",  match = { namespace = "quickshell:session" }, ignore_alpha = 0 })
hl.layer_rule({ name = "qs-anim-notif",  match = { namespace = "quickshell:notificationPopup" }, animation = "fade" })
hl.layer_rule({ name = "qs-blur-bg",     match = { namespace = "quickshell:backgroundWidgets" }, blur = true })
hl.layer_rule({ name = "qs-alpha-bg",    match = { namespace = "quickshell:backgroundWidgets" }, ignore_alpha = 0.05 })
hl.layer_rule({ name = "qs-noanim-screenshot", match = { namespace = "quickshell:screenshot" }, no_anim = true })
hl.layer_rule({ name = "qs-anim-corners-popin", match = { namespace = "quickshell:screenCorners" }, animation = "popin 120%" })
hl.layer_rule({ name = "qs-noanim-lockpusher", match = { namespace = "quickshell:lockWindowPusher" }, no_anim = true })

-- Launchers need to be FAST
hl.layer_rule({ name = "qs-noanim-overview", match = { namespace = "quickshell:overview" }, no_anim = true })
hl.layer_rule({ name = "noanim-gtk4-layer-shell", match = { namespace = "gtk4-layer-shell" }, no_anim = true })
-- outfoxxed's stuff
hl.layer_rule({ name = "outfoxxed-blur-bar",  match = { namespace = "shell:bar" }, blur = true })
hl.layer_rule({ name = "outfoxxed-alpha-bar", match = { namespace = "shell:bar" }, ignore_alpha = 0 })
hl.layer_rule({ name = "outfoxxed-blur-notif",  match = { namespace = "shell:notifications" }, blur = true })
hl.layer_rule({ name = "outfoxxed-alpha-notif", match = { namespace = "shell:notifications" }, ignore_alpha = 0.1 })
