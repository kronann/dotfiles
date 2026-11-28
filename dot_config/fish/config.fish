source /usr/share/cachyos-fish-config/cachyos-config.fish

# overwrite greeting
# potentially disabling fastfetch
# perso : fastfetch court (config : ~/.config/fastfetch/config.jsonc)
function fish_greeting
    fastfetch
end
