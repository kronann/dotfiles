-- Migré depuis hyprland/keybinds.conf
--
-- Ancien comportement : hyprland.conf ouvrait un submap nommé "global" tout
-- en haut (`submap = global`) et n'en sortait jamais, uniquement pour
-- permettre au bind `catchall` de fonctionner. J'avais d'abord essayé de ne
-- pas reproduire ce submap (la doc donne un exemple de `catchall` à la
-- racine) mais testé en instance Hyprland imbriquée, Hyprland refuse
-- clairement : "catchall keybinds are only allowed in submaps." Ce fichier
-- ne fait donc qu'ENREGISTRER les binds (fonction retournée) ; c'est
-- hyprland.lua qui les exécute à l'intérieur de hl.define_submap("global", ...)
-- puis bascule dedans immédiatement, pour reproduire fidèlement l'ancien
-- comportement.
return function()

--!
--##! Shell
-- These absolutely need to be on top, or they won't work consistently
-- NOTE: bind sur un modificateur seul ("tap Super") - la doc Lua exige
-- explicitement le flag `release = true` pour ce cas précis (voir
-- "Binding modkeys only" dans le wiki), contrairement à l'ancien hyprlang
-- où `bindid` (ignore_mods + description) suffisait. Trouvé en debug live
-- après un reboot : sans ce flag, taper Super seul ne déclenchait rien.
-- NOTE (2026-07-18): `quickshell:overviewToggleReleaseInterrupt` (le catchall
-- + les binds CTRL+Super_L/R et souris ci-dessous) empêche
-- `overviewToggleRelease` de s'afficher : le bind tire bien (confirmé via un
-- bind de debug notify-send), mais dès que l'interrupt est actif, le tap
-- Super seul ne montre plus rien. Probable auto-sabotage : catchall semble
-- aussi matcher Super_L lui-même, pas seulement "une autre touche pressée
-- pendant que Super est tenu" (voir la conversation du 2026-07-18).
-- Décision : on vit sans cette protection anti-flicker pour l'instant (léger
-- risque de clignotement de l'overview sur les combos Super+X) - le lanceur
-- via tap Super seul est plus important. À revisiter plus tard si besoin :
-- décommenter et bisecter lequel des binds ci-dessous est le vrai coupable.
hl.bind("SUPER+SUPER_L", hl.dsp.global("quickshell:overviewToggleRelease"), { release = true, description = "Toggle overview/launcher" })
hl.bind("SUPER+SUPER_R", hl.dsp.global("quickshell:overviewToggleRelease"), { release = true }) -- [hidden]
hl.bind("SUPER+SUPER_L", hl.dsp.exec_cmd("qs -c " .. qsConfig .. " ipc call TEST_ALIVE || pkill fuzzel || fuzzel"), { release = true }) -- [hidden] Launcher (fallback)
hl.bind("SUPER+SUPER_R", hl.dsp.exec_cmd("qs -c " .. qsConfig .. " ipc call TEST_ALIVE || pkill fuzzel || fuzzel"), { release = true }) -- [hidden] Launcher (fallback)
-- DÉSACTIVÉ (voir note ci-dessus) :
-- hl.bind("catchall", hl.dsp.global("quickshell:overviewToggleReleaseInterrupt"), { ignore_mods = true, transparent = true, non_consuming = true }) -- [hidden]
-- hl.bind("CTRL+SUPER_L", hl.dsp.global("quickshell:overviewToggleReleaseInterrupt")) -- [hidden]
-- hl.bind("CTRL+SUPER_R", hl.dsp.global("quickshell:overviewToggleReleaseInterrupt")) -- [hidden]
-- hl.bind("SUPER+mouse:272", hl.dsp.global("quickshell:overviewToggleReleaseInterrupt")) -- [hidden]
-- hl.bind("SUPER+mouse:273", hl.dsp.global("quickshell:overviewToggleReleaseInterrupt")) -- [hidden]
-- hl.bind("SUPER+mouse:274", hl.dsp.global("quickshell:overviewToggleReleaseInterrupt")) -- [hidden]
-- hl.bind("SUPER+mouse:275", hl.dsp.global("quickshell:overviewToggleReleaseInterrupt")) -- [hidden]
-- hl.bind("SUPER+mouse:276", hl.dsp.global("quickshell:overviewToggleReleaseInterrupt")) -- [hidden]
-- hl.bind("SUPER+mouse:277", hl.dsp.global("quickshell:overviewToggleReleaseInterrupt")) -- [hidden]
-- hl.bind("SUPER+mouse_up",   hl.dsp.global("quickshell:overviewToggleReleaseInterrupt")) -- [hidden]
-- hl.bind("SUPER+mouse_down", hl.dsp.global("quickshell:overviewToggleReleaseInterrupt")) -- [hidden]

hl.bind("SUPER_L", hl.dsp.global("quickshell:workspaceNumber"), { ignore_mods = true }) -- [hidden]
hl.bind("SUPER_R", hl.dsp.global("quickshell:workspaceNumber"), { ignore_mods = true }) -- [hidden]
hl.bind("SUPER+V",      hl.dsp.global("quickshell:overviewClipboardToggle"), { description = "Clipboard history >> clipboard" })
hl.bind("SUPER+Period", hl.dsp.global("quickshell:overviewEmojiToggle"), { description = "Emoji >> clipboard" })
hl.bind("SUPER+Tab",    hl.dsp.global("quickshell:overviewToggle")) -- [hidden] Toggle overview/launcher (alt)
hl.bind("SUPER+A", hl.dsp.global("quickshell:sidebarLeftToggle"), { description = "Toggle left sidebar" })
hl.bind("SUPER+ALT+A", hl.dsp.global("quickshell:sidebarLeftToggleDetach")) -- [hidden]
-- hl.bind("SUPER+B", hl.dsp.global("quickshell:sidebarLeftToggle")) -- [hidden] (désactivé dans l'original)
hl.bind("SUPER+O", hl.dsp.global("quickshell:sidebarLeftToggle")) -- [hidden]
hl.bind("SUPER+N", hl.dsp.global("quickshell:sidebarRightToggle"), { description = "Toggle right sidebar" })
hl.bind("SUPER+Slash", hl.dsp.global("quickshell:cheatsheetToggle"), { description = "Toggle cheatsheet" })
hl.bind("SUPER+K", hl.dsp.global("quickshell:oskToggle"), { description = "Toggle on-screen keyboard" })
hl.bind("SUPER+M", hl.dsp.global("quickshell:mediaControlsToggle"), { description = "Toggle media controls" })
-- hl.bind("SUPER+G", hl.dsp.global("quickshell:crosshairToggle"), { description = "Toggle crosshair" }) -- [hidden] Dead: quickshell n'enregistre plus ce global shortcut (2026-07-20)
hl.bind("CTRL+ALT+Delete", hl.dsp.global("quickshell:sessionToggle"), { description = "Toggle session menu" })
-- hl.bind("SUPER+J", hl.dsp.global("quickshell:barToggle")) -- Toggle bar (désactivé dans l'original)
hl.bind("CTRL+ALT+Delete", hl.dsp.exec_cmd("qs -c " .. qsConfig .. " ipc call TEST_ALIVE || pkill wlogout || wlogout -p layer-shell")) -- [hidden] Session menu (fallback)
hl.bind("SHIFT+SUPER+ALT+Slash", hl.dsp.exec_cmd("qs -p ~/.config/quickshell/" .. qsConfig .. "/welcome.qml")) -- [hidden] Launch welcome app

hl.bind("XF86MonBrightnessUp",   hl.dsp.exec_cmd("qs -c " .. qsConfig .. " ipc call brightness increment || brightnessctl s 5%+"), { ignore_mods = true }) -- [hidden]
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("qs -c " .. qsConfig .. " ipc call brightness decrement || brightnessctl s 5%-"), { ignore_mods = true }) -- [hidden]
hl.bind("XF86AudioRaiseVolume",  hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 2%+"), { ignore_mods = true }) -- [hidden]
hl.bind("XF86AudioLowerVolume",  hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 2%-"), { ignore_mods = true }) -- [hidden]

hl.bind("XF86AudioMute", hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_SINK@ toggle"), { locked = true }) -- [hidden]
hl.bind("SUPER+SHIFT+M", hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_SINK@ toggle"), { locked = true, description = "Toggle mute" }) -- [hidden]
hl.bind("ALT+XF86AudioMute", hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_SOURCE@ toggle"), { locked = true }) -- [hidden]
hl.bind("XF86AudioMicMute",  hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_SOURCE@ toggle"), { locked = true }) -- [hidden]
hl.bind("SUPER+ALT+M", hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_SOURCE@ toggle"), { locked = true, description = "Toggle mic" }) -- [hidden]
-- hl.bind("CTRL+SUPER+T", hl.dsp.global("quickshell:wallpaperSelectorToggle"), { description = "Wallpaper selector" }) -- [hidden] Dead: quickshell n'enregistre plus ce global shortcut (2026-07-20), le fallback juste en-dessous fait déjà le travail
-- hl.bind("CTRL+SUPER+ALT+T", hl.dsp.global("quickshell:wallpaperSelectorRandom"), { description = "Select random wallpaper" }) -- [hidden] Dead: quickshell n'enregistre plus ce global shortcut (2026-07-20), pas de fallback équivalent
hl.bind("CTRL+SUPER+T", hl.dsp.exec_cmd("qs -c " .. qsConfig .. " ipc call TEST_ALIVE || ~/.config/quickshell/" .. qsConfig .. "/scripts/colors/switchwall.sh"), { description = "Change wallpaper" }) -- [hidden]
hl.bind("CTRL+SUPER+R", hl.dsp.exec_cmd("killall ags agsv1 gjs ydotool qs quickshell; qs -c " .. qsConfig .. " &"), { description = "Restart widgets" })

--##! Utilities
-- Screenshot, Record, OCR, Color picker, Clipboard history
hl.bind("SUPER+V", hl.dsp.exec_cmd("qs -c " .. qsConfig .. " ipc call TEST_ALIVE || pkill fuzzel || cliphist list | fuzzel --match-mode fzf --dmenu | cliphist decode | wl-copy")) -- [hidden] Clipboard history >> clipboard (fallback)
hl.bind("SUPER+Period", hl.dsp.exec_cmd("qs -c " .. qsConfig .. " ipc call TEST_ALIVE || pkill fuzzel || ~/.config/hypr/hyprland/scripts/fuzzel-emoji.sh copy")) -- [hidden] Emoji >> clipboard (fallback)
-- hl.bind("SUPER+SHIFT+S", hl.dsp.global("quickshell:regionScreenshot"), { description = "Screen snip" }) -- [hidden] Dead: quickshell n'enregistre plus ce global shortcut (2026-07-20), remplacé par le fallback hyprshot ci-dessous
hl.bind("SUPER+SHIFT+S", hl.dsp.exec_cmd("qs -c " .. qsConfig .. " ipc call TEST_ALIVE || pidof slurp || hyprshot --freeze --clipboard-only --mode region --silent"), { description = "Screen snip" }) -- [hidden]
-- hl.bind("SUPER+SHIFT+A", hl.dsp.global("quickshell:regionSearch"), { description = "Google Lens" }) -- [hidden] Dead: quickshell n'enregistre plus ce global shortcut (2026-07-20), pas de fallback équivalent
-- OCR
hl.bind("SUPER+SHIFT+T", hl.dsp.exec_cmd([[grim -g "$(slurp $SLURP_ARGS)" "tmp.png" && tesseract "tmp.png" - | wl-copy && rm "tmp.png"]]), { description = "Character recognition" }) -- [hidden]
-- Color picker
hl.bind("SUPER+SHIFT+C", hl.dsp.exec_cmd("hyprpicker -a"), { description = "Pick color (Hex) >> clipboard" })
-- Fullscreen screenshot
-- hl.bind("Print", hl.dsp.exec_cmd("grim - | wl-copy")) -- Screenshot >> clipboard (désactivé dans l'original)
-- hl.bind("CTRL+Print", hl.dsp.exec_cmd([[mkdir -p $(xdg-user-dir PICTURES)/Screenshots && grim $(xdg-user-dir PICTURES)/Screenshots/Screenshot_"$(date '+%Y-%m-%d_%H.%M.%S')".png]])) -- Screenshot >> clipboard & save (désactivé dans l'original)
-- Recording stuff
hl.bind("SUPER+ALT+R", hl.dsp.exec_cmd("~/.config/hypr/hyprland/scripts/record.sh"), { description = "Record region (no sound)" })
hl.bind("CTRL+ALT+R", hl.dsp.exec_cmd("~/.config/hypr/hyprland/scripts/record.sh --fullscreen")) -- [hidden] Record screen (no sound)
hl.bind("SUPER+SHIFT+ALT+R", hl.dsp.exec_cmd("~/.config/hypr/hyprland/scripts/record.sh --fullscreen-sound"), { description = "Record screen (with sound)" })
-- AI
hl.bind("SUPER+SHIFT+ALT+mouse:273", hl.dsp.exec_cmd("~/.config/hypr/hyprland/scripts/ai/primary-buffer-query.sh"), { description = "Generate AI summary for selected text" })

--!
--##! Window
-- Focusing
hl.bind("SUPER+mouse:272", hl.dsp.window.drag(),   { mouse = true, description = "Move" })
hl.bind("SUPER+mouse:274", hl.dsp.window.drag(),   { mouse = true }) -- [hidden]
hl.bind("SUPER+mouse:273", hl.dsp.window.resize(), { mouse = true, description = "Resize" })
hl.bind("SUPER+Left",  hl.dsp.focus({ direction = "left" }))  -- [hidden]
hl.bind("SUPER+Right", hl.dsp.focus({ direction = "right" })) -- [hidden]
hl.bind("SUPER+Up",    hl.dsp.focus({ direction = "up" }))    -- [hidden]
hl.bind("SUPER+Down",  hl.dsp.focus({ direction = "down" }))  -- [hidden]
hl.bind("SUPER+BracketLeft",  hl.dsp.focus({ direction = "left" }))  -- [hidden]
hl.bind("SUPER+BracketRight", hl.dsp.focus({ direction = "right" })) -- [hidden]
hl.bind("SUPER+SHIFT+Left",  hl.dsp.window.move({ direction = "left" }))  -- [hidden]
hl.bind("SUPER+SHIFT+Right", hl.dsp.window.move({ direction = "right" })) -- [hidden]
hl.bind("SUPER+SHIFT+Up",    hl.dsp.window.move({ direction = "up" }))    -- [hidden]
hl.bind("SUPER+SHIFT+Down",  hl.dsp.window.move({ direction = "down" }))  -- [hidden]
hl.bind("ALT+F4", hl.dsp.window.close()) -- [hidden] Close (Windows)
hl.bind("SUPER+Q", hl.dsp.window.close(), { description = "Close" })
hl.bind("SUPER+SHIFT+ALT+Q", hl.dsp.exec_cmd("hyprctl kill"), { description = "Forcefully zap a window" })

-- Window split ratio
-- hl.bind("SUPER+Semicolon", hl.dsp.layout("splitratio -0.1")) -- [hidden] (désactivé dans l'original)
-- hl.bind("SUPER+Colon", hl.dsp.layout("splitratio +0.1")) -- [hidden] (désactivé dans l'original)

-- Positioning mode
hl.bind("SUPER+ALT+Space", hl.dsp.window.float({ action = "toggle" }), { description = "Float/Tile" })
hl.bind("SUPER+D", hl.dsp.window.fullscreen({ mode = "maximized" }), { description = "Maximize" })
hl.bind("SUPER+F", hl.dsp.window.fullscreen({ mode = "fullscreen" }), { description = "Fullscreen" })
hl.bind("SUPER+ALT+F", hl.dsp.window.fullscreen_state({ internal = 0, client = 3 }), { description = "Fullscreen spoof" }) -- FIXME: vérifier la forme exacte des arguments après bascule
hl.bind("SUPER+P", hl.dsp.window.pin(), { description = "Pin" })

-- We use raw keycodes because some keyboard layouts register number keys as different chars. The codes can be verified with `wev`
-- keypad numbers
hl.bind("SUPER+ALT+code:87", hl.dsp.exec_cmd("~/.config/hypr/hyprland/scripts/workspace_action.sh movetoworkspacesilent 1"))  -- [hidden]
hl.bind("SUPER+ALT+code:88", hl.dsp.exec_cmd("~/.config/hypr/hyprland/scripts/workspace_action.sh movetoworkspacesilent 2"))  -- [hidden]
hl.bind("SUPER+ALT+code:89", hl.dsp.exec_cmd("~/.config/hypr/hyprland/scripts/workspace_action.sh movetoworkspacesilent 3"))  -- [hidden]
hl.bind("SUPER+ALT+code:83", hl.dsp.exec_cmd("~/.config/hypr/hyprland/scripts/workspace_action.sh movetoworkspacesilent 4"))  -- [hidden]
hl.bind("SUPER+ALT+code:84", hl.dsp.exec_cmd("~/.config/hypr/hyprland/scripts/workspace_action.sh movetoworkspacesilent 5"))  -- [hidden]
hl.bind("SUPER+ALT+code:85", hl.dsp.exec_cmd("~/.config/hypr/hyprland/scripts/workspace_action.sh movetoworkspacesilent 6"))  -- [hidden]
hl.bind("SUPER+ALT+code:79", hl.dsp.exec_cmd("~/.config/hypr/hyprland/scripts/workspace_action.sh movetoworkspacesilent 7"))  -- [hidden]
hl.bind("SUPER+ALT+code:80", hl.dsp.exec_cmd("~/.config/hypr/hyprland/scripts/workspace_action.sh movetoworkspacesilent 8"))  -- [hidden]
hl.bind("SUPER+ALT+code:81", hl.dsp.exec_cmd("~/.config/hypr/hyprland/scripts/workspace_action.sh movetoworkspacesilent 9"))  -- [hidden]
hl.bind("SUPER+ALT+code:90", hl.dsp.exec_cmd("~/.config/hypr/hyprland/scripts/workspace_action.sh movetoworkspacesilent 10")) -- [hidden]

hl.bind("SUPER+SHIFT+mouse_down", hl.dsp.window.move({ workspace = "r-1" })) -- [hidden]
hl.bind("SUPER+SHIFT+mouse_up",   hl.dsp.window.move({ workspace = "r+1" })) -- [hidden]
hl.bind("SUPER+ALT+mouse_down",   hl.dsp.window.move({ workspace = "-1" }))  -- [hidden]
hl.bind("SUPER+ALT+mouse_up",     hl.dsp.window.move({ workspace = "+1" }))  -- [hidden]

hl.bind("SUPER+ALT+Page_Down", hl.dsp.window.move({ workspace = "+1" }))   -- [hidden]
hl.bind("SUPER+ALT+Page_Up",   hl.dsp.window.move({ workspace = "-1" }))   -- [hidden]
hl.bind("SUPER+SHIFT+Page_Down", hl.dsp.window.move({ workspace = "r+1" })) -- [hidden]
hl.bind("SUPER+SHIFT+Page_Up",   hl.dsp.window.move({ workspace = "r-1" })) -- [hidden]
hl.bind("CTRL+SUPER+SHIFT+Right", hl.dsp.window.move({ workspace = "r+1" })) -- [hidden]
hl.bind("CTRL+SUPER+SHIFT+Left",  hl.dsp.window.move({ workspace = "r-1" })) -- [hidden]

hl.bind("SUPER+ALT+S", hl.dsp.window.move({ workspace = "special", follow = false }), { description = "Send to scratchpad" })

hl.bind("CTRL+SUPER+S", hl.dsp.workspace.toggle_special()) -- [hidden]

--##! Workspace
-- Switching
-- We use raw keycodes because some keyboard layouts register number keys as different chars. The codes can be verified with `wev`
-- keypad numbers
-- Ces 10 binds utilisaient `bindp` dans l'ancien .conf : flag "p" = dont_inhibit
-- (bypasse les inhibiteurs de raccourcis des apps plein écran, ex. jeux), pas un
-- déclenchement "au press" comme le nom pourrait le laisser penser.
hl.bind("SUPER+code:87", hl.dsp.focus({ workspace = 1 }),  { dont_inhibit = true }) -- [hidden]
hl.bind("SUPER+code:88", hl.dsp.focus({ workspace = 2 }),  { dont_inhibit = true }) -- [hidden]
hl.bind("SUPER+code:89", hl.dsp.focus({ workspace = 3 }),  { dont_inhibit = true }) -- [hidden]
hl.bind("SUPER+code:83", hl.dsp.focus({ workspace = 4 }),  { dont_inhibit = true }) -- [hidden]
hl.bind("SUPER+code:84", hl.dsp.focus({ workspace = 5 }),  { dont_inhibit = true }) -- [hidden]
hl.bind("SUPER+code:85", hl.dsp.focus({ workspace = 6 }),  { dont_inhibit = true }) -- [hidden]
hl.bind("SUPER+code:79", hl.dsp.focus({ workspace = 7 }),  { dont_inhibit = true }) -- [hidden]
hl.bind("SUPER+code:80", hl.dsp.focus({ workspace = 8 }),  { dont_inhibit = true }) -- [hidden]
hl.bind("SUPER+code:81", hl.dsp.focus({ workspace = 9 }),  { dont_inhibit = true }) -- [hidden]
hl.bind("SUPER+code:90", hl.dsp.focus({ workspace = 10 }), { dont_inhibit = true }) -- [hidden]

hl.bind("CTRL+SUPER+Right", hl.dsp.focus({ workspace = "r+1" })) -- [hidden]
hl.bind("CTRL+SUPER+Left",  hl.dsp.focus({ workspace = "r-1" })) -- [hidden]
hl.bind("CTRL+SUPER+ALT+Right", hl.dsp.focus({ workspace = "m+1" })) -- [hidden]
hl.bind("CTRL+SUPER+ALT+Left",  hl.dsp.focus({ workspace = "m-1" })) -- [hidden]
hl.bind("SUPER+Page_Down", hl.dsp.focus({ workspace = "+1" })) -- [hidden]
hl.bind("SUPER+Page_Up",   hl.dsp.focus({ workspace = "-1" })) -- [hidden]
hl.bind("CTRL+SUPER+Page_Down", hl.dsp.focus({ workspace = "r+1" })) -- [hidden]
hl.bind("CTRL+SUPER+Page_Up",   hl.dsp.focus({ workspace = "r-1" })) -- [hidden]
hl.bind("SUPER+mouse_up",   hl.dsp.focus({ workspace = "+1" })) -- [hidden]
hl.bind("SUPER+mouse_down", hl.dsp.focus({ workspace = "-1" })) -- [hidden]
hl.bind("CTRL+SUPER+mouse_up",   hl.dsp.focus({ workspace = "r+1" })) -- [hidden]
hl.bind("CTRL+SUPER+mouse_down", hl.dsp.focus({ workspace = "r-1" })) -- [hidden]
-- Special
hl.bind("SUPER+S", hl.dsp.workspace.toggle_special(), { description = "Toggle scratchpad" })
hl.bind("SUPER+mouse:275", hl.dsp.workspace.toggle_special()) -- [hidden]
hl.bind("CTRL+SUPER+BracketLeft",  hl.dsp.focus({ workspace = "-1" })) -- [hidden]
hl.bind("CTRL+SUPER+BracketRight", hl.dsp.focus({ workspace = "+1" })) -- [hidden]
hl.bind("CTRL+SUPER+Up",   hl.dsp.focus({ workspace = "r-5" })) -- [hidden]
hl.bind("CTRL+SUPER+Down", hl.dsp.focus({ workspace = "r+5" })) -- [hidden]

--##! Virtual machines
hl.bind("SUPER+ALT+F1", hl.dsp.exec_cmd([[notify-send 'Entered Virtual Machine submap' 'Keybinds disabled. Hit Super+Alt+F1 to escape' -a 'Hyprland' && hyprctl dispatch 'hl.dsp.submap("virtual-machine")']]), { description = "Disable keybinds" })
hl.define_submap("virtual-machine", function()
    hl.bind("SUPER+ALT+F1", hl.dsp.exec_cmd([[notify-send 'Exited Virtual Machine submap' 'Keybinds re-enabled' -a 'Hyprland' && hyprctl dispatch 'hl.dsp.submap("reset")']])) -- [hidden]
end)

--!
-- Testing
hl.bind("SUPER+ALT+f11", hl.dsp.exec_cmd([==[bash -c 'RANDOM_IMAGE=$(find ~/Pictures -type f | grep -v -i "nipple" | grep -v -i "pussy" | shuf -n 1); ACTION=$(notify-send "Test notification with body image" "This notification should contain your user account <b>image</b> and <a href=\"https://discord.com/app\">Discord</a> <b>icon</b>. Oh and here is a random image in your Pictures folder: <img src=\"$RANDOM_IMAGE\" alt=\"Testing image\"/>" -a "Hyprland keybind" -p -h "string:image-path:/var/lib/AccountsService/icons/$USER" -t 6000 -i "discord" -A "openImage=Open profile image" -A "action2=Open the random image" -A "action3=Useless button"); [[ $ACTION == *openImage ]] && xdg-open "/var/lib/AccountsService/icons/$USER"; [[ $ACTION == *action2 ]] && xdg-open \"$RANDOM_IMAGE\"']==])) -- [hidden]
hl.bind("SUPER+ALT+f12", hl.dsp.exec_cmd([==[bash -c 'RANDOM_IMAGE=$(find ~/Pictures -type f | grep -v -i "nipple" | grep -v -i "pussy" | shuf -n 1); ACTION=$(notify-send "Test notification" "This notification should contain a random image in your <b>Pictures</b> folder and <a href=\"https://discord.com/app\">Discord</a> <b>icon</b>.\n<i>Flick right to dismiss!</i>" -a "Discord (fake)" -p -h "string:image-path:$RANDOM_IMAGE" -t 6000 -i "discord" -A "openImage=Open profile image" -A "action2=Useless button" -A "action3=Cry more"); [[ $ACTION == *openImage ]] && xdg-open "/var/lib/AccountsService/icons/$USER"']==])) -- [hidden]
hl.bind("SUPER+ALT+Equal", hl.dsp.exec_cmd([[notify-send "Urgent notification" "Ah hell no" -u critical -a 'Hyprland keybind']])) -- [hidden]

--##! Session
-- hl.bind("SUPER+L", hl.dsp.exec_cmd("loginctl lock-session"), { description = "Lock" }) -- (désactivé dans l'original)
-- hl.bind("SUPER+SHIFT+L", hl.dsp.exec_cmd("systemctl suspend || loginctl suspend"), { locked = true, description = "Suspend system" }) -- (désactivé dans l'original)
-- hl.bind("switch:on:Lid Switch", hl.dsp.exec_cmd("systemctl suspend || loginctl suspend"), { locked = true }) -- [hidden] Suspend when laptop lid is closed (désactivé dans l'original)
-- hl.bind("CTRL+SHIFT+ALT+SUPER+Delete", hl.dsp.exec_cmd("systemctl poweroff || loginctl poweroff"), { description = "Shutdown" }) -- [hidden] (désactivé dans l'original)

--##! Screen
-- Zoom
hl.bind("SUPER+Minus", hl.dsp.exec_cmd("qs -c " .. qsConfig .. " ipc call zoom zoomOut"), { repeating = true, description = "Zoom out" })
hl.bind("SUPER+Equal", hl.dsp.exec_cmd("qs -c " .. qsConfig .. " ipc call zoom zoomIn"), { repeating = true, description = "Zoom in" })
hl.bind("SUPER+Minus", hl.dsp.exec_cmd("qs -c " .. qsConfig .. " ipc call TEST_ALIVE || ~/.config/hypr/hyprland/scripts/zoom.sh decrease 0.1"), { repeating = true }) -- [hidden] Zoom out
hl.bind("SUPER+Equal", hl.dsp.exec_cmd("qs -c " .. qsConfig .. " ipc call TEST_ALIVE || ~/.config/hypr/hyprland/scripts/zoom.sh increase 0.1"), { repeating = true }) -- [hidden] Zoom in

--##! Media
hl.bind("SUPER+SHIFT+N", hl.dsp.exec_cmd([[playerctl next || playerctl position `bc <<< "100 * $(playerctl metadata mpris:length) / 1000000 / 100"`]]), { locked = true, description = "Next track" })
hl.bind("XF86AudioNext", hl.dsp.exec_cmd([[playerctl next || playerctl position `bc <<< "100 * $(playerctl metadata mpris:length) / 1000000 / 100"`]]), { locked = true }) -- [hidden]
hl.bind("XF86AudioPrev", hl.dsp.exec_cmd("playerctl previous"), { locked = true }) -- [hidden]
hl.bind("SUPER+SHIFT+ALT+mouse:275", hl.dsp.exec_cmd("playerctl previous")) -- [hidden]
hl.bind("SUPER+SHIFT+ALT+mouse:276", hl.dsp.exec_cmd([[playerctl next || playerctl position `bc <<< "100 * $(playerctl metadata mpris:length) / 1000000 / 100"`]])) -- [hidden]
hl.bind("SUPER+SHIFT+B", hl.dsp.exec_cmd("playerctl previous"), { locked = true, description = "Previous track" })
hl.bind("SUPER+SHIFT+P", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true, description = "Play/pause media" })
hl.bind("XF86AudioPlay", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true }) -- [hidden]
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true }) -- [hidden]

--##! Apps
hl.bind("SUPER+T", hl.dsp.exec_cmd([[~/.config/hypr/hyprland/scripts/launch_first_available.sh  "${TERMINAL}" "kitty -1" "foot" "alacritty" "wezterm" "konsole" "kgx" "uxterm" "xterm"]])) -- [hidden] (terminal) (alt)
hl.bind("CTRL+ALT+T", hl.dsp.exec_cmd([[~/.config/hypr/hyprland/scripts/launch_first_available.sh "${TERMINAL}" "kitty -1" "foot" "alacritty" "wezterm" "konsole" "kgx" "uxterm" "xterm"]])) -- [hidden] (terminal) (pour les gens sous Ubuntu)
hl.bind("SUPER+E", hl.dsp.exec_cmd([[kitty -1 fish -c yazi]]), { description = "File manager (yazi)" })
hl.bind("SUPER+SHIFT+E", hl.dsp.exec_cmd([[~/.config/hypr/hyprland/scripts/launch_first_available.sh "dolphin" "nautilus" "nemo" "thunar" "${TERMINAL}" "kitty -1 fish -c yazi"]]), { description = "File manager" })
hl.bind("SUPER+X", hl.dsp.exec_cmd([[~/.config/hypr/hyprland/scripts/launch_first_available.sh "kate" "gnome-text-editor" "emacs"]]), { description = "Text editor" })
hl.bind("CTRL+SUPER+V", hl.dsp.exec_cmd([[~/.config/hypr/hyprland/scripts/launch_first_available.sh "pavucontrol-qt" "pavucontrol"]]), { description = "Volume mixer" })
hl.bind("SUPER+I", hl.dsp.exec_cmd([[XDG_CURRENT_DESKTOP=gnome ~/.config/hypr/hyprland/scripts/launch_first_available.sh "qs -p ~/.config/quickshell/]] .. qsConfig .. [[/settings.qml" "systemsettings" "gnome-control-center" "better-control"]]), { description = "Settings app" })
hl.bind("CTRL+SHIFT+Escape", hl.dsp.exec_cmd([[~/.config/hypr/hyprland/scripts/launch_first_available.sh "gnome-system-monitor" "plasma-systemmonitor --page-name Processes" "command -v btop && kitty -1 fish -c btop"]]), { description = "Task manager" })

-- Cursed stuff
-- Make window not amogus large
hl.bind("CTRL+SUPER+Backslash", hl.dsp.window.resize({ x = 640, y = 480, exact = true })) -- [hidden]

end
