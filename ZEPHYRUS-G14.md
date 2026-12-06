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
- **Plymouth desactive** : `plymouth.enable=0` a la place de `splash` dans `KERNEL_CMDLINE[default]` de `/etc/default/limine`, puis `sudo limine-update`.
  L'animation de demarrage se figeait parfois au chargement du pilote NVIDIA, et l'ecran de connexion
  (greetd) attendait sa fermeture sans limite : PC bloque au demarrage.
- **Batterie** : `asusctl battery limit 80`
- **Eclairage en veille** : `asusctl aura power keyboard --boot --awake --shutdown` (clavier eteint en veille ;
  ROG Control Center, Aura, etats d'alimentation). La barre Slash est deja eteinte en veille (`show_on_sleep: false`).
- **EPP asusd** : ROG Control Center, "EPP for Balanced Policy" = `Power` (`profile_balanced_epp` dans `/etc/asusd/asusd.ron`). Le profil Quiet n'est pas disponible : au reveil, asusd applique Balanced et remettait le CPU en `balance_power`.
- **Profil silencieux / performance** : `sudo ~/dotfiles/system/install.sh` (helper `g14-profile`, service, regle udev, sudoers, et asusd ne change plus de profil au branchement). Quiet par defaut, `Super+Shift+G` pour jouer. Ne plus choisir de profil dans Noctalia / ROG Control Center : Balanced fait boucler asusd (RTX reveillee, ventilos), Quiet est cache par le noyau ([asusctl #387](https://github.com/OpenGamingCollective/asusctl/issues/387)).
- **Widget barre G14** (plugin local `greg/g14-profile` : mode + batterie, clic gauche = silencieux/perf, clic droit = 100 % une fois) : `noctalia msg plugins source add perso path ~/.config/noctalia/plugins-perso` puis `noctalia msg plugins enable greg/g14-profile`, et ajouter `greg/g14-profile:profile` a la barre.
- **Coller au clic molette dans Brave** : `gsettings set org.gnome.desktop.interface gtk-enable-primary-paste true` (gsettings-desktop-schemas le met a false ; Chromium le respecte, en plus de `middle_click_paste` de Hyprland).
- **Paquets** : `sudo pacman -S ttf-firacode-nerd zoxide yazi zed neovide tesseract tesseract-data-{eng,fra,jpn} gpu-screen-recorder`
- **Plugin Hyprland** : `sudo pacman -S hyprpm`, puis `hyprpm update`, `hyprpm add https://github.com/raybbian/hyprtasking`, `hyprpm enable hyprtasking`. Relancer `hyprpm update` apres chaque mise a jour de Hyprland.
- **Plugins yazi** : `ya pkg install`
- **nvm** : installer fisher, puis `fisher update` (lit `fish_plugins`), puis `nvm install lts` et `set -U nvm_default_version lts` (`latest` peut installer une alpha ; sans version par defaut, npm vise `/usr/lib` et echoue)
- **Navigateur par defaut** : `env -u BROWSER xdg-settings set default-web-browser brave-browser.desktop`
- **Gestionnaire de fichiers par defaut** : `xdg-mime default dev.noctalia.luciole.desktop inode/directory`
- **Plugins Noctalia** : `noctalia msg plugins enable blackbartblues/keymap`
  et `noctalia msg plugins enable noctalia/screen_recorder`
- **Reglages de l'interface Noctalia** : `dot_local/state/noctalia/settings.toml`,
  a copier dans `~/.local/state/noctalia/` avec Noctalia ferme (il reecrit ce fichier).
- **fish** : l'ancienne config complete (starship, nnn, z) est sur `main`.

## Pieges connus

- `/etc/profile.d/Hyprland.sh` (paquet `cachyos-hypr-noctalia`) force
  `GBM_BACKEND=nvidia-drm` car il ne detecte pas le driver `xe` : neutralise par
  `unset GBM_BACKEND` dans `dot_config/uwsm/env`.
- Ne pas remettre les variables NVIDIA de l'ancienne config (`GBM_BACKEND`,
  `LIBVA_DRIVER_NAME=nvidia`, `WLR_DRM_NO_ATOMIC`...) : le bureau tourne sur l'iGPU Intel.
- Le mot de passe sudo se tape avec la disposition active (Alt+Espace pour basculer
  jp / fr / ergol / us).
