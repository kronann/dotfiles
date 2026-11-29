#!/bin/sh
sleep 3
case $(cat /sys/class/power_supply/ACAD/online) in
    0) powerprofilesctl set power-saver ;;
    1) powerprofilesctl set performance ;;
esac
