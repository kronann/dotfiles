-- Raccourcis Hyprland (base CachyOS + perso), organises pour le cheatsheet (Super+/).
-- Format lu par le plugin Noctalia Keymap : categories "-- N. Nom" et une
-- `description = "..."` litterale sur chaque ligne de bind.
-- Les chiffres sont lies par keycode (code:10 = 1 ... code:14 = 5) pour marcher
-- quelle que soit la disposition (jp, fr AZERTY, ergol, us).

local noctCall = "noctalia msg "
local launchPrefix = "uwsm app -- "

-- 1. Applications
hl.bind("SUPER + Return", hl.dsp.exec_cmd(launchPrefix .. TERMINAL), { description = "Terminal (kitty)" })
hl.bind("F12", hl.dsp.exec_cmd([[sh -c 'm=$(hyprctl activeworkspace -j | jq -r .monitor); kitten quick-access-terminal --instance-group "qat-$m" -o output_name="$m"']]), { description = "Terminal deroulant (guake)" })
hl.bind("SUPER + B", hl.dsp.exec_cmd(launchPrefix .. BROWSER), { description = "Navigateur (Brave)" })
hl.bind("SUPER + W", hl.dsp.exec_cmd(launchPrefix .. BROWSER), { description = "Navigateur (Brave)" })
hl.bind("SUPER + E", hl.dsp.exec_cmd(launchPrefix .. TERMINAL .. " -e yazi"), { description = "Fichiers (yazi)" })
hl.bind("SUPER + SHIFT + E", hl.dsp.exec_cmd(launchPrefix .. FILE_MANAGER), { description = "Fichiers (luciole)" })
hl.bind("SUPER + C", hl.dsp.exec_cmd(launchPrefix .. "zeditor"), { description = "Editeur de code (zed)" })
hl.bind("SUPER + T", hl.dsp.exec_cmd(launchPrefix .. EDITOR), { description = "Editeur texte (neovide)" })
hl.bind("CONTROL + SHIFT + Escape", hl.dsp.exec_cmd(launchPrefix .. TERMINAL .. " -e btop"), { description = "Moniteur systeme (btop)" })
hl.bind("XF86Calculator", hl.dsp.exec_cmd(launchPrefix .. CALCULATOR), { description = "Calculatrice" })
hl.bind("XF86Launch1", hl.dsp.exec_cmd(launchPrefix .. "rog-control-center"), { description = "ROG Control Center (touche M4)" })
hl.bind("XF86Launch2", hl.dsp.exec_cmd(launchPrefix .. "rog-control-center"), { description = "ROG Control Center (touche M4)" })
hl.bind("XF86Launch3", hl.dsp.exec_cmd(launchPrefix .. "rog-control-center"), { description = "ROG Control Center (touche M4)" })
hl.bind("XF86Launch4", hl.dsp.exec_cmd(launchPrefix .. "rog-control-center"), { description = "ROG Control Center (touche M4)" })

hl.bind("ALT + Space", hl.dsp.exec_cmd("hyprctl switchxkblayout all next"), { locked = true, description = "Disposition clavier suivante" })

-- 2. Noctalia
hl.bind("SUPER + SUPER_L", hl.dsp.exec_cmd(noctCall .. "panel-toggle launcher"), { release = true, description = "Lanceur (tap Super)" })
hl.bind("SUPER + period", hl.dsp.exec_cmd(noctCall .. "panel-toggle launcher /emo"), { description = "Emojis" })
hl.bind("SUPER + V", hl.dsp.exec_cmd(noctCall .. "panel-toggle clipboard"), { description = "Historique presse-papiers" })
hl.bind("SUPER + A", hl.dsp.exec_cmd(noctCall .. "panel-toggle control-center notifications"), { description = "Notifications" })
hl.bind("SUPER + X", hl.dsp.exec_cmd(noctCall .. "panel-toggle control-center"), { description = "Centre de controle" })
hl.bind("SUPER + Z", hl.dsp.exec_cmd(noctCall .. "settings-toggle"), { description = "Parametres Noctalia" })
hl.bind("SUPER + SHIFT + W", hl.dsp.exec_cmd(noctCall .. "panel-toggle wallpaper"), { description = "Fond d'ecran" })
hl.bind("SUPER + Tab", hl.dsp.exec_cmd(noctCall .. "window-switcher"), { description = "Selecteur de fenetres" })
hl.bind("SUPER + CONTROL + W", hl.dsp.exec_cmd(noctCall ..
"panel-toggle noctalia/wallhaven:browser"), { description =
 "Fonds d'ecran Wallhaven (internet)" })
hl.bind("SUPER + slash", hl.dsp.exec_cmd(noctCall .. "panel-toggle kenn/keybind-cheatsheet:cheatsheet"), { description = "Cheatsheet des raccourcis" })

-- 3. Fenetres
hl.bind("SUPER + Q", hl.dsp.window.close(), { description = "Fermer la fenetre" })
hl.bind("ALT + F4", hl.dsp.window.close(), { description = "Fermer la fenetre" })
hl.bind("SUPER + Delete", hl.dsp.window.kill(), { description = "Tuer la fenetre (force)" })
hl.bind("SUPER + D", hl.dsp.window.fullscreen({ mode = 1 }), { description = "Plein fenetre (maximiser)" })
hl.bind("SUPER + F", hl.dsp.window.fullscreen(), { description = "Plein ecran" })
hl.bind("SUPER + ALT + Space", hl.dsp.window.float({ action = "toggle" }), { description = "Flottant / tuile" })
hl.bind("SUPER + J", hl.dsp.layout("togglesplit"), { description = "Inverser la division" })
hl.bind("ALT + Tab", hl.dsp.window.cycle_next(), { description = "Fenetre suivante" })
hl.bind("SUPER + Left", hl.dsp.focus({ direction = "left" }), { description = "Focus a gauche" })
hl.bind("SUPER + Right", hl.dsp.focus({ direction = "right" }), { description = "Focus a droite" })
hl.bind("SUPER + Up", hl.dsp.focus({ direction = "up" }), { description = "Focus en haut" })
hl.bind("SUPER + Down", hl.dsp.focus({ direction = "down" }), { description = "Focus en bas" })
hl.bind("SUPER + SHIFT + Left", hl.dsp.window.move({ direction = "l" }), { description = "Deplacer a gauche" })
hl.bind("SUPER + SHIFT + Right", hl.dsp.window.move({ direction = "r" }), { description = "Deplacer a droite" })
hl.bind("SUPER + SHIFT + Up", hl.dsp.window.move({ direction = "u" }), { description = "Deplacer en haut" })
hl.bind("SUPER + SHIFT + Down", hl.dsp.window.move({ direction = "d" }), { description = "Deplacer en bas" })
hl.bind("SUPER + CONTROL + h", hl.dsp.window.move({ direction = "l" }), { description = "Deplacer a gauche" })
hl.bind("SUPER + CONTROL + l", hl.dsp.window.move({ direction = "r" }), { description = "Deplacer a droite" })
hl.bind("SUPER + CONTROL + j", hl.dsp.window.move({ direction = "u" }), { description = "Deplacer en haut" })
hl.bind("SUPER + CONTROL + k", hl.dsp.window.move({ direction = "d" }), { description = "Deplacer en bas" })
hl.bind("SUPER + ALT + h", hl.dsp.window.resize({ x = -40, y = 0 }), { repeating = true, description = "Retrecir en largeur" })
hl.bind("SUPER + ALT + l", hl.dsp.window.resize({ x = 40, y = 0 }), { repeating = true, description = "Elargir" })
hl.bind("SUPER + ALT + k", hl.dsp.window.resize({ x = 0, y = -40 }), { repeating = true, description = "Reduire en hauteur" })
hl.bind("SUPER + ALT + j", hl.dsp.window.resize({ x = 0, y = 40 }), { repeating = true, description = "Agrandir en hauteur" })
hl.bind("SUPER + mouse:272", hl.dsp.window.drag(), { description = "Deplacer a la souris" })
hl.bind("SUPER + mouse:273", hl.dsp.window.resize(), { description = "Redimensionner a la souris" })

-- 4. Workspaces
hl.bind("SUPER + code:10", hl.dsp.focus({ workspace = 1 }), { description = "Workspace 1 (re-appui = precedent)" })
hl.bind("SUPER + code:11", hl.dsp.focus({ workspace = 2 }), { description = "Workspace 2 (re-appui = precedent)" })
hl.bind("SUPER + code:12", hl.dsp.focus({ workspace = 3 }), { description = "Workspace 3 (re-appui = precedent)" })
hl.bind("SUPER + code:13", hl.dsp.focus({ workspace = 4 }), { description = "Workspace 4 (re-appui = precedent)" })
hl.bind("SUPER + code:14", hl.dsp.focus({ workspace = 5 }), { description = "Workspace 5 (re-appui = precedent)" })
hl.bind("SUPER + G", hl.dsp.focus({ workspace = "name:gaming" }), { description = "Workspace gaming (jeux)" })
hl.bind("SUPER + SHIFT + G", hl.dsp.exec_cmd([[sh -c 'notify-send "Profil ASUS" "$(sudo -n /usr/local/bin/g14-profile toggle)"']]), { description = "Profil silencieux / performance (jeux)" })
hl.bind("SUPER + ALT + code:10", hl.dsp.window.move({ workspace = 1, follow = false }), { description = "Envoyer la fenetre au workspace 1" })
hl.bind("SUPER + ALT + code:11", hl.dsp.window.move({ workspace = 2, follow = false }), { description = "Envoyer la fenetre au workspace 2" })
hl.bind("SUPER + ALT + code:12", hl.dsp.window.move({ workspace = 3, follow = false }), { description = "Envoyer la fenetre au workspace 3" })
hl.bind("SUPER + ALT + code:13", hl.dsp.window.move({ workspace = 4, follow = false }), { description = "Envoyer la fenetre au workspace 4" })
hl.bind("SUPER + ALT + code:14", hl.dsp.window.move({ workspace = 5, follow = false }), { description = "Envoyer la fenetre au workspace 5" })
hl.bind("SUPER + CONTROL + code:10", hl.dsp.window.move({ workspace = 1 }), { description = "Envoyer et suivre au workspace 1" })
hl.bind("SUPER + CONTROL + code:11", hl.dsp.window.move({ workspace = 2 }), { description = "Envoyer et suivre au workspace 2" })
hl.bind("SUPER + CONTROL + code:12", hl.dsp.window.move({ workspace = 3 }), { description = "Envoyer et suivre au workspace 3" })
hl.bind("SUPER + CONTROL + code:13", hl.dsp.window.move({ workspace = 4 }), { description = "Envoyer et suivre au workspace 4" })
hl.bind("SUPER + CONTROL + code:14", hl.dsp.window.move({ workspace = 5 }), { description = "Envoyer et suivre au workspace 5" })
hl.bind("SUPER + CONTROL + Right", hl.dsp.focus({ workspace = "m+1" }), { description = "Workspace suivant" })
hl.bind("SUPER + CONTROL + Left", hl.dsp.focus({ workspace = "m-1" }), { description = "Workspace precedent" })
hl.bind("SUPER + CONTROL + Down", hl.dsp.focus({ workspace = "emptym" }), { description = "Premier workspace vide" })
hl.bind("SUPER + CONTROL + SHIFT + Right", hl.dsp.window.move({ workspace = "m+1" }), { description = "Envoyer au workspace suivant" })
hl.bind("SUPER + CONTROL + SHIFT + Left", hl.dsp.window.move({ workspace = "m-1" }), { description = "Envoyer au workspace precedent" })
hl.bind("SUPER + mouse_down", hl.dsp.focus({ workspace = "m-1" }), { description = "Workspace precedent (molette)" })
hl.bind("SUPER + mouse_up", hl.dsp.focus({ workspace = "m+1" }), { description = "Workspace suivant (molette)" })
hl.bind("SUPER + S", hl.dsp.workspace.toggle_special(), { description = "Afficher / masquer le scratchpad" })
hl.bind("SUPER + ALT + S", hl.dsp.window.move({ workspace = "special" }), { description = "Envoyer au scratchpad" })

hl.bind("SUPER + SHIFT + code:10", hl.dsp.window.move({ monitor = "eDP-1" }), { description = "Envoyer la fenetre sur le portable" })
hl.bind("SUPER + SHIFT + code:11", hl.dsp.window.move({ monitor = "desc:Beihai Century Joint Innovation Technology Co.Ltd P2710V MAX" }), { description = "Envoyer la fenetre sur l'ecran externe" })
hl.bind("SUPER + SHIFT + mouse_up", hl.dsp.window.move({ monitor = "-1" }), { description = "Envoyer a l'ecran precedent (molette)" })
hl.bind("SUPER + SHIFT + mouse_down", hl.dsp.window.move({ monitor = "+1" }), { description = "Envoyer a l'ecran suivant (molette)" })

-- 5. Captures
hl.bind("SUPER + SHIFT + S", hl.dsp.exec_cmd(noctCall .. "screenshot-region --copy-to-clipboard --save-to-file --no-pipe-to-command"), { description = "Capture zone -> presse-papiers + fichier" })
hl.bind("SUPER + SHIFT + A", hl.dsp.exec_cmd(noctCall .. "screenshot-region --pipe-to-command --no-copy-to-clipboard --no-save-to-file"), { description = "Capture zone -> annoter (swash)" })
hl.bind("SUPER + SHIFT + T", hl.dsp.exec_cmd([[sh -c 'g=$(slurp) || exit; grim -g "$g" - | tesseract stdin stdout -l eng+fra+jpn 2>/dev/null | wl-copy']]), { description = "OCR zone -> texte copie" })
hl.bind("SUPER + SHIFT + C", hl.dsp.exec_cmd("hyprpicker -a -n"), { description = "Selecteur de couleur" })
hl.bind("SUPER + SHIFT + R", hl.dsp.exec_cmd(noctCall .. "plugin noctalia/screen_recorder:service all toggle"), { description = "Enregistrer l'ecran (start/stop)" })

-- 6. Session
hl.bind("SUPER + Escape", hl.dsp.exec_cmd(noctCall .. "session lock"), { description = "Verrouiller" })
hl.bind("SUPER + L", hl.dsp.exec_cmd(noctCall .. "session lock"), { description = "Verrouiller" })
hl.bind("SUPER + CONTROL + Escape", hl.dsp.exec_cmd(noctCall .. "session lock-and-suspend"), { locked = true, description = "Verrouiller + mise en veille" })
hl.bind("CONTROL + ALT + Delete", hl.dsp.exec_cmd(noctCall .. "panel-toggle session"), { description = "Menu d'extinction" })
hl.bind("SUPER + ALT + C", hl.dsp.exec_cmd(noctCall .. "panel-toggle session"), { description = "Menu d'extinction" })
hl.bind("CONTROL + SHIFT + SUPER + Delete", hl.dsp.exec_cmd(noctCall .. "session shutdown"), { description = "Eteindre" })

-- 7. Materiel
hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd(noctCall .. "volume-up"), { locked = true, repeating = true, description = "Volume +" })
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd(noctCall .. "volume-down"), { locked = true, repeating = true, description = "Volume -" })
hl.bind("XF86AudioMute", hl.dsp.exec_cmd(noctCall .. "volume-mute"), { locked = true, description = "Couper le son" })
hl.bind("XF86AudioMicMute", hl.dsp.exec_cmd(noctCall .. "mic-mute"), { locked = true, description = "Couper le micro (M3)" })
hl.bind("XF86AudioPlay", hl.dsp.exec_cmd(noctCall .. "media toggle"), { locked = true, description = "Lecture / pause" })
hl.bind("XF86AudioPause", hl.dsp.exec_cmd(noctCall .. "media toggle"), { locked = true, description = "Lecture / pause" })
hl.bind("XF86AudioNext", hl.dsp.exec_cmd(noctCall .. "media next"), { locked = true, description = "Piste suivante" })
hl.bind("XF86AudioPrev", hl.dsp.exec_cmd(noctCall .. "media previous"), { locked = true, description = "Piste precedente" })
hl.bind("XF86MonBrightnessUp", hl.dsp.exec_cmd(noctCall .. "brightness-up"), { locked = true, repeating = true, description = "Luminosite +" })
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd(noctCall .. "brightness-down"), { locked = true, repeating = true, description = "Luminosite -" })

-- 8. Zoom
local function zoomfunction(value)
    local zoomvalue = hl.get_config("cursor:zoom_factor")
    hl.config({ cursor = { zoom_factor = math.max(1.0, math.min(3.0, zoomvalue + value)) } })
end
hl.bind("SUPER + Minus", function() zoomfunction(-0.3) end, { repeating = true, description = "Zoom -" })
hl.bind("SUPER + Plus", function() zoomfunction(0.3) end, { repeating = true, description = "Zoom +" })
