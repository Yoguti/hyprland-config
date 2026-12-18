--------------------------------
---- WINDOWS AND WORKSPACES ----
--------------------------------

-- See https://wiki.hypr.land/Configuring/Basics/Window-Rules/
-- and https://wiki.hypr.land/Configuring/Basics/Workspace-Rules/

-- Example window rules that are useful

hl.window_rule({
    -- Ignore maximize requests from all apps. You'll probably like this.
    name  = "suppress-maximize-events",
    match = { class = ".*" },

    suppress_event = "maximize",
})
-- suppressMaximizeRule:set_enabled(false)

hl.window_rule({
    -- Fix some dragging issues with XWayland
    name  = "fix-xwayland-drags",
    match = {
        class      = "^$",
        title      = "^$",
        xwayland   = true,
        float      = true,
        fullscreen = false,
        pin        = false,
    },

    no_focus = true,
})

-- SATTY

hl.window_rule({
    name = "satty-float",
    match = {
        class = "com.gabm.satty",
    },
    float = true,
    center = true,
    size = "80% 80%",
})

-- FIREFOX PICTURE-IN-PICTURE

hl.window_rule({
    name = "firefox-pip",
    match = {
        title = "^(Picture-in-Picture)$",
    },
    float = true,
    pin = true,
    keep_aspect_ratio = true,
    center = true,
    size = "25% 25%",
})

-- DISCORD: only kitty and discord get transparency

hl.window_rule({
    name = "discord-opacity",
    match = { class = "^(discord|vesktop|WebCord)$" },
    opacity = "0.94 override 0.84 override",
})

-- JOGOS: o ES-DE, os emuladores e o Fightcade abrem em tela cheia, em vez de dividir
-- a tela com a janela do ES-DE
hl.window_rule({
    name  = "games-fullscreen",
    match = { class = "^(es-de|com\\.libretro\\.RetroArch|retroarch|Fightcade)$" },
    fullscreen = true,
})

-- Emulador do Fightcade (FBNeo pelo Wine): janela flutuante. Forçar tela
-- cheia pelo Hyprland deixa a imagem deslocada; use Alt+Enter no emulador.
hl.window_rule({
    name  = "fightcade-emulator",
    match = { class = "^(fcadefbneo\\.exe)$" },
    float = true,
    center = true,
})
