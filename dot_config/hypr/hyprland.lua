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
-- reproduit donc fidèlement l'ancien `exec = hyprctl dispatch submap global`
-- : un hyprctl externe, asynchrone, qui n'a ce problème. Comme l'ancien
-- `exec` (pas `exec-once`), ceci tourne à CHAQUE reload, pas juste au
-- démarrage.
hl.define_submap("global", function()
    registerHyprlandKeybinds()
    registerCustomKeybinds()
end)
hl.exec_cmd([[hyprctl dispatch 'hl.dsp.submap("global")']])
