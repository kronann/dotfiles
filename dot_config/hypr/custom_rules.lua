-- Migré depuis custom/rules.conf

-- Firedragon
hl.window_rule({
    name = "firedragon-workspace",
    match = { class = "^(firedragon)$" },
    workspace = "2 silent",
})
hl.window_rule({
    name = "firedragon-nofocus-elsewhere",
    match = { class = "^(firedragon)$", workspace = "^(?!2).*$" },
    no_focus = true,
})

-- Brave
hl.window_rule({
    name = "brave-workspace",
    match = { class = "^(brave-browser)$" },
    workspace = "2",
})
hl.window_rule({
    name = "brave-scroll-touchpad",
    match = { class = "brave-browser" },
    scroll_touchpad = 0.5,
})

hl.window_rule({
    name = "wine-proton-noanim",
    match = { title = "^(Steam|Proton|Wine|DXVK|VKD3D)" },
    no_anim = true,
})
hl.window_rule({
    name = "wine-proton-noshadow",
    match = { title = "^(Steam|Proton|Wine|DXVK|VKD3D)" },
    no_shadow = true,
})
hl.window_rule({
    name = "wine-proton-opaque",
    match = { title = "^(Steam|Proton|Wine|DXVK|VKD3D)" },
    opaque = true,
})

hl.window_rule({
    name = "kitty-scroll-touchpad",
    match = { class = "kitty" },
    scroll_touchpad = 3,
})
