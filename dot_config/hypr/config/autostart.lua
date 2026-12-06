-- Auto-start config
-- if you dont use UWSM add your auto start programs here, otherwise use XDG autostart https://wiki.archlinux.org/title/XDG_Autostart

hl.on("hyprland.start", function ()
    hl.exec_cmd("dbus-update-activation-environment --systemd --all")
    hl.exec_cmd("noctalia")
    hl.exec_cmd("hyprpm reload -n") -- charge les plugins (hyprtasking)
    hl.exec_cmd("~/.config/hypr/scripts/veille-ecran-externe.sh") -- ecran externe coupe pendant la veille (bug hub USB-C)
    hl.exec_cmd("xhost +SI:localuser:root")
end)
