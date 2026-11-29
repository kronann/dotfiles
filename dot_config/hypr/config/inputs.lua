-- Input configuration

hl.config({
    input = {
        -- sensitivity = -0.25,
        accel_profile = "flat",
    },
    -- Uncomment the section below to enable software cursors; this can help with cursor display or behavior issues
    -- cursor = {
    --     no_hardware_cursors = 1,
    -- },
})

-- perso : workspaces a 3 doigts (comme avant). Supprime : 3 doigts bas = close,
-- 3 doigts gauche = float (rendaient les fenetres flottantes / les fermaient).
hl.gesture({ fingers = 3, direction = "horizontal", action = "workspace" })
-- perso : meme action que Super+D ; le geste natif "fullscreen"/"maximize" faisait disparaitre la barre
hl.gesture({ fingers = 3, direction = "up", action = function() hl.dispatch(hl.dsp.window.fullscreen({ mode = 1 })) end })
-- perso : plugin hyprtasking (hyprpm), vue d'ensemble ; sans effet si le plugin n'est pas charge
hl.gesture({ fingers = 3, direction = "down", action = function()
    local ht = hl.plugin.hyprtasking
    if ht then ht.toggle("cursor") end
end })
-- les gestes du plugin interceptent tous les swipes 3 doigts : coupes (option connue seulement si le plugin est charge)
if hl.plugin.hyprtasking then
    hl.config({ plugin = { hyprtasking = { bg_color = 0xff000000, gestures = { enabled = false }, grid = { rows = 2, cols = 3 } } } })
end
