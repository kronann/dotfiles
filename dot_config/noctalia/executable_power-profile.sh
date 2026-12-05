#!/bin/sh
sleep 8  # asusd change le profil ~4 s apres le debranchement
ac=$(cat /sys/class/power_supply/ACAD/online)
etat=${XDG_RUNTIME_DIR:-/tmp}/power-profile-ac
# a la limite de charge (80 %), Noctalia relance ces hooks toutes les ~6 min :
# n'agir que si le secteur a vraiment change, pour garder un choix manuel
[ "$(cat "$etat" 2>/dev/null)" = "$ac" ] && exit 0
echo "$ac" > "$etat"
case $ac in
    0) powerprofilesctl set power-saver ;;
    1) powerprofilesctl set performance ;;
esac
