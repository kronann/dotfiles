-- Migré depuis custom/keybinds.conf
-- Fonction retournée : exécutée par hyprland.lua dans le submap "global"
-- (voir la note dans hyprland_keybinds.lua).
return function()

hl.bind("CTRL+SUPER+Slash", hl.dsp.exec_cmd("xdg-open ~/.config/illogical-impulse/config.json"), { description = "Edit shell config" })
hl.bind("CTRL+SUPER+ALT+Slash", hl.dsp.exec_cmd([[${TERMINAL} -e ${EDITOR} ~/.config/hypr/custom_keybinds.lua]]), { description = "Edit extra keybinds" })

hl.bind("SUPER+backspace", hl.dsp.exec_cmd("hyprpanel t dashboardmenu"), { description = "open Menu" })
hl.bind("XF86Launch1", hl.dsp.exec_cmd("rog-control-center"), { description = "open Rog center" })
hl.bind("SUPER+SHIFT+P", hl.dsp.exec_cmd([[hyprshot --freeze --mode region --output-folder ~/Pictures/Screenshots --filename "screenshot_$(date +%Y%m%d_%H%M%S).png" && wl-copy < ~/Pictures/Screenshots/$(ls ~/Pictures/Screenshots/screenshot_*.png | tail -1)]]), { description = "Part of Screenshot >> clipboard AND create image" })

hl.bind("SUPER+ALT+Left",  hl.dsp.window.move({ workspace = "-1" }), { description = "Move to next workspace" })
hl.bind("SUPER+ALT+Right", hl.dsp.window.move({ workspace = "+1" }), { description = "Move to previous workspace" })
hl.bind("F12", hl.dsp.workspace.toggle_special(), { description = "Toggle scratchpad F12" })

-- Windows
hl.bind("SUPER+CTRL+h", hl.dsp.window.move({ direction = "left" }),  { description = "Move windows left" })
hl.bind("SUPER+CTRL+l", hl.dsp.window.move({ direction = "right" }), { description = "Move windows right" })
hl.bind("SUPER+CTRL+j", hl.dsp.window.move({ direction = "up" }),    { description = "Move windows up" })
hl.bind("SUPER+CTRL+k", hl.dsp.window.move({ direction = "down" }),  { description = "Move windows down" })

hl.bind("SUPER+ALT+h", hl.dsp.window.resize({ x = -40, y = 0 }), { repeating = true })
hl.bind("SUPER+ALT+l", hl.dsp.window.resize({ x = 40, y = 0 }),  { repeating = true })
hl.bind("SUPER+ALT+k", hl.dsp.window.resize({ x = 0, y = -40 }), { repeating = true })
hl.bind("SUPER+ALT+j", hl.dsp.window.resize({ x = 0, y = 40 }),  { repeating = true })

hl.bind("SUPER+M", hl.dsp.global("quickshell:sidebarLeftToggle")) -- [hidden]
hl.bind("CTRL+SUPER+B", hl.dsp.exec_cmd("hyprpanel toggleWindow bar-0"), { description = "Toggle bar" })
-- window.swap() n'accepte que left/right/up/down (testé en instance imbriquée),
-- pas de notion "next" native. Le dispatcher brut "swapnext" n'a pas
-- d'équivalent dans hl.dsp (ni hl.dsp.window, ni exec_raw ne le supportent,
-- testé), et `hyprctl dispatch swapnext` est cassé depuis la migration Lua
-- (0.55+ parse l'argument de `dispatch` comme une expression Lua, pas comme
-- un nom de dispatcher brut). Ce bind ne fait donc rien pour l'instant.
hl.bind("SUPER+J", hl.dsp.exec_cmd("hyprctl dispatch swapnext"), { description = "Swap next" })
hl.bind("CTRL+SUPER+J", hl.dsp.layout("swapsplit"), { description = "Swap split" })

-- Screenshot
hl.bind("SUPER+SHIFT+S", hl.dsp.exec_cmd("qs -p ~/.config/quickshell/" .. qsConfig .. "/screenshot.qml || pidof slurp || hyprshot --freeze --clipboard-only --mode region --silent"), { description = "Screen snip" })

hl.bind("SUPER+P", hl.dsp.exec_cmd("grim - | wl-copy"), { locked = true, description = "Screenshot >> clipboard" })
hl.bind("SUPER+CTRL+P", hl.dsp.exec_cmd([[mkdir -p $(xdg-user-dir PICTURES)/Screenshots && grim $(xdg-user-dir PICTURES)/Screenshots/Screenshot_"$(date '+%Y-%m-%d_%H.%M.%S')".png]]), { locked = true, description = "Screenshot >> clipboard & save" })

for i = 1, 10 do
    local target = i % 10 -- 10 -> 10ème espace, la commande shell gère déjà le nom "10"
    hl.bind("SUPER+ALT+" .. target, hl.dsp.exec_cmd("~/.config/hypr/hyprland/scripts/workspace_action.sh movetoworkspacesilent " .. i)) -- [hidden]
end

--##! Workspace
-- Switching
for i = 1, 10 do
    local target = i % 10
    hl.bind("SUPER+" .. target, hl.dsp.exec_cmd("~/.config/hypr/hyprland/scripts/workspace_action.sh workspace " .. i)) -- [hidden]
end

-- toggle windows
hl.bind("ALT+Tab", hl.dsp.window.cycle_next()) -- [hidden] sus keybind
hl.bind("ALT+Tab", hl.dsp.window.bring_to_top()) -- [hidden] bring it to the top

-- Session
hl.bind("SUPER+Escape", hl.dsp.exec_cmd("loginctl lock-session"), { description = "Lock" })
hl.bind("SUPER+CTRL+Escape", hl.dsp.exec_cmd("sleep 0.1 && systemctl suspend || loginctl suspend"), { locked = true, description = "Suspend system" })
hl.bind("CTRL+SHIFT+ALT+SUPER+Delete", hl.dsp.exit(), { description = "Kill hyprland session" })
hl.bind("CTRL+SHIFT+SUPER+Delete", hl.dsp.exec_cmd("systemctl poweroff || loginctl poweroff"), { description = "Shutdown" })

hl.bind("SUPER+Return", hl.dsp.exec_cmd([[~/.config/hypr/hyprland/scripts/launch_first_available.sh "$TERMINAL" "kitty --config ~/.config/kitty/kitty.conf" "foot" "alacritty" "wezterm" "konsole" "kgx" "uxterm" "xterm"]]), { description = "Terminal" })
hl.bind("SUPER+B", hl.dsp.exec_cmd([[~/.config/hypr/hyprland/scripts/launch_first_available.sh "google-chrome-stable" "zen-browser" "firefox" "brave" "chromium" "microsoft-edge-stable" "opera" "librewolf"]]), { description = "Browser" })
hl.bind("SUPER+C", hl.dsp.exec_cmd([[~/.config/hypr/hyprland/scripts/launch_first_available.sh "zeditor" "zed" "code" "codium" "cursor" "zedit" "kate" "gnome-text-editor" "emacs" "command -v nvim && kitty -1 nvim" "command -v micro && kitty -1 micro"]]), { description = "Code editor" })

end
