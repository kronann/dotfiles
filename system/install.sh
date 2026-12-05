#!/bin/sh
# A lancer avec sudo depuis ~/dotfiles/system
set -eu
cd "$(dirname "$0")"
install -m 755 g14-profile /usr/local/bin/g14-profile
install -m 644 g14-profile.service /etc/systemd/system/g14-profile.service
install -m 644 90-g14-profile.rules /etc/udev/rules.d/90-g14-profile.rules
visudo -cf g14-profile.sudoers && install -m 440 g14-profile.sudoers /etc/sudoers.d/g14-profile
systemctl stop asusd
cp -a /etc/asusd/asusd.ron /etc/asusd/asusd.ron.avant-g14-profile
sed -i 's/change_platform_profile_on_battery: true/change_platform_profile_on_battery: false/; s/change_platform_profile_on_ac: true/change_platform_profile_on_ac: false/' /etc/asusd/asusd.ron
systemctl start asusd
grep -E 'change_platform_profile_on_(ac|battery)' /etc/asusd/asusd.ron
udevadm control --reload
systemctl daemon-reload
systemctl enable --now g14-profile.service
echo "profil ASUS : $(cat /sys/class/platform-profile/platform-profile-0/profile)"
