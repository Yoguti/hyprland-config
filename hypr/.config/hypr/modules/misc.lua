-----------------------
---- LOOK AND FEEL ----
-----------------------
--
--  ~ NEO-TOKYO / WIRED ~
--  black glass, hairline borders, one red line and one cold cyan
--  sharp corners, fast mechanical motion, no soft glow
--
--  void      #06080a      wire      #0d1217
--  steel     #1c262d      ash       #7a8a94
--  bone      #dfe8ec      cyan      #35e0e8
--  akira red #ff2f3c      amber     #ffb020

-- Refer to https://wiki.hypr.land/Configuring/Basics/Variables/
hl.config({
    general = {
        gaps_in  = 4,
        gaps_out = 8,

        border_size = 1,

        col = {
            -- focused: red bleeding into cyan, hard 90 degree sweep
            active_border = {
                colors = { "rgba(ff2f3cff)", "rgba(ff2f3cff)", "rgba(35e0e8ff)" },
                angle  = 90,
            },
            -- everything else is dead circuitry
            inactive_border = "rgba(1c262dcc)",
        },

        -- Set to true to enable resizing windows by clicking and dragging on borders and gaps
        resize_on_border = true,

        -- Please see https://wiki.hypr.land/Configuring/Advanced-and-Cool/Tearing/ before you turn this on
        allow_tearing = false,
    },

    decoration = {
        -- terminals, not pills
        rounding       = 0,
        rounding_power = 2,

        -- Change transparency of focused and unfocused windows
        active_opacity   = 1.0,
        inactive_opacity = 1.0,

        -- no lamplight: just enough depth to separate panes from the void
        shadow = {
            enabled        = true,
            range          = 8,
            render_power   = 4,
            offset         = { 0, 2 },
            color          = 0xcc000000,
            color_inactive = 0x66000000,
        },

        -- cold, clean glass with a faint signal grain
        blur = {
            enabled            = true,
            size               = 4,
            passes             = 2,
            vibrancy           = 0.08,
            vibrancy_darkness  = 0.5,
            noise              = 0.02,
            contrast           = 1.2,
            brightness         = 0.7,
            popups             = true,
            popups_ignorealpha = 0.4,
        },
    },

    animations = {
        enabled = true,
    },
})

-- kitty lower opacity
hl.window_rule({
    name = "kitty-opacity",
    match = { class = "^kitty$" },
    opacity = "0.80 override 0.65 override",
    no_blur = true,
})

-- Default curves and animations, see https://wiki.hypr.land/Configuring/Advanced-and-Cool/Animations/
hl.curve("easeOutQuint",   { type = "bezier", points = { {0.23, 1},    {0.32, 1}    } })
hl.curve("easeInOutCubic", { type = "bezier", points = { {0.65, 0.05}, {0.36, 1}    } })
hl.curve("linear",         { type = "bezier", points = { {0, 0},       {1, 1}       } })
hl.curve("almostLinear",   { type = "bezier", points = { {0.5, 0.5},   {0.75, 1}    } })
hl.curve("quick",          { type = "bezier", points = { {0.15, 0},    {0.1, 1}     } })

-- machine motion: arrives fast, stops dead, never bounces
hl.curve("cut",            { type = "bezier", points = { {0.05, 0.9},  {0.1,  1}    } })
hl.curve("servo",          { type = "bezier", points = { {0.4,  0},    {0.15, 1}    } })

-- Default springs
hl.curve("easy",           { type = "spring", mass = 1, stiffness = 238.1191, dampening = 24.21279333 })
-- stiff and overdamped: actuator, not rubber
hl.curve("actuator",       { type = "spring", mass = 0.7, stiffness = 420, dampening = 34 })

hl.animation({ leaf = "global",        enabled = true,  speed = 10,   bezier = "cut" })
hl.animation({ leaf = "border",        enabled = true,  speed = 12,   bezier = "cut" })
hl.animation({ leaf = "borderangle",   enabled = false })
hl.animation({ leaf = "windows",       enabled = true,  speed = 6,    spring = "actuator" })
hl.animation({ leaf = "windowsIn",     enabled = true,  speed = 7,    bezier = "cut",          style = "popin 96%" })
hl.animation({ leaf = "windowsOut",    enabled = true,  speed = 6,    bezier = "servo",        style = "popin 97%" })
hl.animation({ leaf = "fadeIn",        enabled = true,  speed = 6,    bezier = "linear" })
hl.animation({ leaf = "fadeOut",       enabled = true,  speed = 6,    bezier = "linear" })
hl.animation({ leaf = "fade",          enabled = true,  speed = 6,    bezier = "linear" })
hl.animation({ leaf = "layers",        enabled = true,  speed = 8,    bezier = "cut" })
hl.animation({ leaf = "layersIn",      enabled = true,  speed = 8,    bezier = "cut",          style = "fade" })
hl.animation({ leaf = "layersOut",     enabled = true,  speed = 7,    bezier = "linear",       style = "fade" })
hl.animation({ leaf = "fadeLayersIn",  enabled = true,  speed = 6,    bezier = "linear" })
hl.animation({ leaf = "fadeLayersOut", enabled = true,  speed = 6,    bezier = "linear" })
hl.animation({ leaf = "workspaces",    enabled = true,  speed = 7,    bezier = "cut",          style = "slidefade 15%" })
hl.animation({ leaf = "workspacesIn",  enabled = true,  speed = 7,    bezier = "cut",          style = "slidefade 15%" })
hl.animation({ leaf = "workspacesOut", enabled = true,  speed = 7,    bezier = "cut",          style = "slidefade 15%" })
hl.animation({ leaf = "zoomFactor",    enabled = true,  speed = 9,    bezier = "quick" })

-- Ref https://wiki.hypr.land/Configuring/Basics/Workspace-Rules/
-- "Smart gaps" / "No gaps when only"
-- uncomment all if you wish to use that.
-- hl.workspace_rule({ workspace = "w[tv1]", gaps_out = 0, gaps_in = 0 })
-- hl.workspace_rule({ workspace = "f[1]",   gaps_out = 0, gaps_in = 0 })
-- hl.window_rule({
--     name  = "no-gaps-wtv1",
--     match = { float = false, workspace = "w[tv1]" },
--     border_size = 0,
--     rounding    = 0,
-- })
-- hl.window_rule({
--     name  = "no-gaps-f1",
--     match = { float = false, workspace = "f[1]" },
--     border_size = 0,
--     rounding    = 0,
-- })

-- XWayland apps (ex.: VLC 3) renderizam em resolução nativa em vez de
-- serem esticadas pela escala 1.5 do monitor (que deixava tudo pixelado)
hl.config({
    xwayland = {
        force_zero_scaling = true,
    },
})

-- Sem o wallpaper padrão do Hyprland (menina de anime) nem logo
-- em telas sem papel de parede.
hl.config({
    misc = {
        force_default_wallpaper = 0,
        disable_hyprland_logo   = true,
    },
})

-- Programas abrem no workspace onde foram iniciados, mesmo se você trocar
-- de workspace enquanto carregam. 2 = vale para todas as janelas do
-- programa (o Discord abre primeiro a janelinha de update e só depois a
-- principal; com 1 só a janelinha ficava no lugar certo).
hl.config({
    misc = {
        initial_workspace_tracking = 2,
    },
})
