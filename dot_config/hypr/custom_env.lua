-- Migré depuis custom/env.conf
-- Chargé après hyprland_env.lua : QT_QPA_PLATFORM est donc réécrasé ici
-- (wayland -> wayland;xcb) comme dans l'ancien .conf.

-- NVIDIA base (driver 580.95.05)
hl.env("LIBVA_DRIVER_NAME", "nvidia")
hl.env("GBM_BACKEND", "nvidia-drm")
hl.env("__GLX_VENDOR_LIBRARY_NAME", "nvidia")
hl.env("NVD_BACKEND", "direct")

-- NVIDIA performance
hl.env("__GL_GSYNC_ALLOWED", "1")
hl.env("__GL_VRR_ALLOWED", "1")
hl.env("WLR_DRM_NO_ATOMIC", "1")

-- Wayland essentials
hl.env("XDG_SESSION_TYPE", "wayland")
hl.env("XDG_CURRENT_DESKTOP", "Hyprland")
hl.env("XDG_SESSION_DESKTOP", "Hyprland")

-- Force Wayland pour les apps
hl.env("GDK_BACKEND", "wayland,x11")
hl.env("QT_QPA_PLATFORM", "wayland;xcb")
hl.env("SDL_VIDEO_DRIVER", "wayland")

-- Cursor (NVIDIA workaround classique)
hl.env("XCURSOR_SIZE", "25")
hl.env("HYPRCURSOR_SIZE", "25")
hl.env("WLR_NO_HARDWARE_CURSORS", "1")

-- Apps par défaut
hl.env("BROWSER", "brave")
hl.env("EDITOR", "micro")
hl.env("SHELL", "/usr/bin/fish")
hl.env("FILEMANAGER", "thunar")

-- si besoin __NV_PRIME_RENDER_OFFLOAD=1 __GLX_VENDOR_LIBRARY_NAME=nvidia ton_app
