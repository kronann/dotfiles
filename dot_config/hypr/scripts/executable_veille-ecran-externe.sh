#!/bin/sh
# Coupe l'ecran externe avant la veille et le rallume au reveil.
# Le hub USB-C le fait disparaitre pendant la veille ; au reveil, Hyprland/aquamarine
# n'arrivait plus a rallumer eDP-1 (CRTC echanges, "crtc failed restore").
externe='desc:Beihai Century Joint Innovation Technology Co.Ltd P2710V MAX'
dbus-monitor --system "type='signal',interface='org.freedesktop.login1.Manager',member='PrepareForSleep'" |
while read -r ligne; do
    case $ligne in
        *"boolean true"*) hyprctl eval "hl.monitor({ output = \"$externe\", disabled = true })" ;;
        *"boolean false"*) sleep 2; hyprctl reload ;;  # reload = remet les moniteurs de perso.lua
    esac
done
