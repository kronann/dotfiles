#!/bin/sh
sleep 8  # asusd change le profil ~4 s apres le debranchement
case $(cat /sys/class/power_supply/ACAD/online) in
    0) powerprofilesctl set power-saver ;;
    1) powerprofilesctl set performance ;;
esac
