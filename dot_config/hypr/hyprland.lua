-- Point d'entrée de la config Hyprland (remplace hyprland.conf).
-- Migration hyprlang -> Lua (Hyprland 0.55+, https://hypr.land/news/26_lua/).
--
-- Reproduit la même structure que l'ancien hyprland.conf : les fichiers
-- "hyprland_*" sont l'équivalent des anciens hyprland/*.conf (base gérée par
-- l'installeur illogical-impulse), les fichiers "custom_*" sont l'équivalent
-- de custom/*.conf (tes overrides). Même ORDRE de chargement que l'ancien
-- `source=`, donc les mêmes valeurs gagnent en cas de conflit
-- (ex: col.active_border défini dans hyprland_colors puis réécrasé par
-- custom_general, exactement comme avant).
--
-- Validé en instance Hyprland imbriquée (WLR_BACKENDS=wayland Hyprland),
-- sans toucher à la session live, avant chaque itération.

-- Variable partagée entre tous les fichiers requis (équivalent de
-- `$qsConfig = ii` dans l'ancien hyprland.conf). Déclarée SANS `local` pour
-- rester une variable globale visible dans tous les require() ci-dessous.
qsConfig = "ii"

-- Défauts (hyprland/)
require("hyprland_env")
require("hyprland_execs")
require("hyprland_general")
require("hyprland_rules")
require("hyprland_colors")
local registerHyprlandKeybinds = require("hyprland_keybinds")

-- Custom
require("custom_env")
require("custom_execs")
require("custom_general")
require("custom_rules")
local registerCustomKeybinds = require("custom_keybinds")

-- Les binds doivent vivre dans un submap nommé pour que le bind `catchall`
-- (utilisé par le toggle d'overview de quickshell) soit accepté par
-- Hyprland ("catchall keybinds are only allowed in submaps"). On reproduit
-- donc le `submap = global` permanent de l'ancien hyprland.conf : on définit
-- le submap avec tous les binds dedans, puis on y bascule.
--
-- IMPORTANT : `hl.dispatch(hl.dsp.submap(...))` en direct ici fait CRASHER
-- Hyprland (SEGV dans Config::Actions::setSubmap / CEventManager::postEvent,
-- confirmé par un crash report obtenu en instance imbriquée) car l'event
-- loop n'est pas encore prêt au moment du parsing initial de la config. On
-- passe donc par un hyprctl externe (hl.exec_cmd), asynchrone, qui n'a ce
-- problème.
--
-- MAIS : appeler hl.exec_cmd() directement ICI (au parsing, donc à la
-- création du ConfigManager) spawn le process hyprctl AVANT que le socket
-- IPC du compositeur ne soit prêt à accepter des connexions (confirmé via
-- les logs : "Executing hyprctl dispatch ..." apparaît bien avant "Creating
-- the PointerManager/EventManager" et l'init du backend DRM). Le hyprctl
-- externe échoue alors silencieusement à se connecter, et AUCUN bind n'est
-- actif au démarrage (incident vécu deux fois : boot -> touche Super morte).
--
-- Fix : `hl.on("hyprland.start", ...)` a été essayé, mais le callback est
-- rappelé lui aussi trop tôt (vérifié : même log "Executing hyprctl
-- dispatch" avant "Creating the PointerManager/EventManager") — cet event
-- signale que le socket Wayland (pour les clients graphiques) est prêt, pas
-- que le socket de contrôle IPC de hyprctl l'est. On ne peut donc pas se
-- fier à un event précis : on poll/retry le dispatch jusqu'à ce que le
-- socket de contrôle réponde (max 10s), quel que soit le moment où il
-- devient réellement disponible.
hl.define_submap("global", function()
    registerHyprlandKeybinds()
    registerCustomKeybinds()
end)

local function activateGlobalSubmap()
    hl.exec_cmd([[for i in $(seq 1 100); do hyprctl dispatch 'hl.dsp.submap("global")' 2>/dev/null && break; sleep 0.1; done]])
end

hl.on("hyprland.start", activateGlobalSubmap)
hl.on("config.reloaded", activateGlobalSubmap)
