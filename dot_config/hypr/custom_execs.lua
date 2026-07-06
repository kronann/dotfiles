-- Migré depuis custom/execs.conf
-- Attention : dans l'ancien .conf ceci était un `exec` (pas `exec-once`),
-- donc la commande est relancée à CHAQUE `hyprctl reload`, pas seulement
-- au démarrage. On garde ce comportement en appelant hl.exec_cmd()
-- directement au niveau racine du fichier (pas dans hl.on("hyprland.start")).
hl.exec_cmd("libinput-gestures-setup restart")
