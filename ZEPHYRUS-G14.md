# ROG Zephyrus G14 GU405AR (2026) — CachyOS + Hyprland (Lua) + Noctalia

Intel Panther Lake (driver `xe`) + RTX 5070 Ti, OLED 2880x1800@120, clavier JIS.
Base : config Hyprland Lua par defaut de CachyOS (`dot_config/hypr/config/*.lua`).
Les ajustements perso sont dans `config/perso.lua` (charge en dernier) ; quelques
fichiers CachyOS sont modifies directement (`inputs.lua`, `variables.lua`, `binds.lua`),
reperes par un commentaire `perso`.

## Reglages hors dotfiles (a refaire a la main sur une reinstall)

- **Luminosite OLED** : parametre noyau `xe.enable_dpcd_backlight=1`
  dans `/etc/default/limine` (`KERNEL_CMDLINE[default]`), puis `sudo limine-update`.
  Sans lui, `intel_backlight` change de valeur mais pas l'ecran.
- **Batterie** : `asusctl battery limit 80`
- **Police kitty** : `sudo pacman -S ttf-firacode-nerd`
- **Navigateur par defaut** : `env -u BROWSER xdg-settings set default-web-browser brave-browser.desktop`
- **Plugin Noctalia Keymap** : `noctalia msg plugins enable blackbartblues/keymap`

## Pieges connus

- `/etc/profile.d/Hyprland.sh` (paquet `cachyos-hypr-noctalia`) force
  `GBM_BACKEND=nvidia-drm` car il ne detecte pas le driver `xe` : neutralise par
  `unset GBM_BACKEND` dans `dot_config/uwsm/env`.
- Ne pas remettre les variables NVIDIA de l'ancienne config (`GBM_BACKEND`,
  `LIBVA_DRIVER_NAME=nvidia`, `WLR_DRM_NO_ATOMIC`...) : le bureau tourne sur l'iGPU Intel.
- Le mot de passe sudo se tape avec la disposition active (Alt+Shift pour basculer
  jp / fr / ergol / us).
