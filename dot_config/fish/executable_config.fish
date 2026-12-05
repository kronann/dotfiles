source /usr/share/cachyos-fish-config/cachyos-config.fish

# overwrite greeting
# potentially disabling fastfetch
# perso : fastfetch court (config : ~/.config/fastfetch/config.jsonc)
function fish_greeting
    fastfetch
end

# zoxide : z <dossier> saute au dossier le plus utilise, zi pour choisir
zoxide init fish | source
