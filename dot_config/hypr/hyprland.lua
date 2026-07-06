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
-- Voir hyprland_keybinds.lua pour une note importante sur le submap
-- "global" de l'ancien config, qui n'est PAS reproduit ici.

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
require("hyprland_keybinds")

-- Custom
require("custom_env")
require("custom_execs")
require("custom_general")
require("custom_rules")
require("custom_keybinds")
