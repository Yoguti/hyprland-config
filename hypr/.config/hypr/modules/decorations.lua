-----------------------
---- LOOK AND FEEL ----
-----------------------
--
--  ~ autumn coffeehouse ~
--  honey -> cinnamon -> mulled plum, steam and warm shadow
--
--  honey       #f0b24a      cinnamon   #c2542b
--  pumpkin     #e08b3c      cranberry  #8c3b58
--  mulled wine #5e3a5e      moss       #7c8c5a
--  oat foam    #f2e3d0      espresso   #2b1d16

-- Refer to https://wiki.hypr.land/Configuring/Basics/Variables/
hl.config({
    general = {
        gaps_in  = 10,
        gaps_out = 24,

        border_size = 2,

        col = {
            -- focused window wears the whole autumn gradient
            active_border = {
                colors = { "rgba(f0b24aee)", "rgba(e08b3cee)", "rgba(c2542bee)", "rgba(8c3b58ee)", "rgba(5e3a5eee)" },
                angle  = 45,
            },
            -- everything else settles into cold coffee
            inactive_border = "rgba(4a352baa)",
        },

        -- Set to true to enable resizing windows by clicking and dragging on borders and gaps
        resize_on_border = true,

        -- Please see https://wiki.hypr.land/Configuring/Advanced-and-Cool/Tearing/ before you turn this on
        allow_tearing = false,

    },

    decoration = {
        rounding       = 16,
        rounding_power = 2.4,

        -- Change transparency of focused and unfocused windows
        active_opacity   = 1.0,
        inactive_opacity = 1.0,

        -- warm, low, close: lamplight rather than spotlight
        shadow = {
            enabled       = true,
            range         = 28,
            render_power  = 2,
            offset        = { 0, 6 },
            color         = 0x992b1d16,
            color_inactive = 0x552b1d16,
        },

        -- steam off the cup
        blur = {
            enabled     = true,
            size        = 7,
            passes      = 3,
            vibrancy    = 0.24,
            vibrancy_darkness = 0.15,
            noise       = 0.014,
            contrast    = 1.05,
            brightness  = 0.92,
            popups      = true,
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

-- cozy additions: slower settles, nothing snaps
hl.curve("pourOver",       { type = "bezier", points = { {0.22, 0.9},  {0.12, 1}    } })
hl.curve("driftingLeaf",   { type = "bezier", points = { {0.34, 0.9},  {0.2,  1}    } })

-- Default springs
hl.curve("easy",           { type = "spring", mass = 1, stiffness = 238.1191, dampening = 24.21279333 })
-- softer, heavier: like setting a mug down
hl.curve("mug",            { type = "spring", mass = 1.1, stiffness = 170, dampening = 23 })

hl.animation({ leaf = "global",        enabled = true,  speed = 8,    bezier = "pourOver" })
hl.animation({ leaf = "border",        enabled = true,  speed = 8,    bezier = "driftingLeaf" })
hl.animation({ leaf = "borderangle",   enabled = true,  speed = 100,  bezier = "linear",       style = "loop" })
hl.animation({ leaf = "windows",       enabled = true,  speed = 4.2,  spring = "mug" })
hl.animation({ leaf = "windowsIn",     enabled = true,  speed = 3.6,  spring = "mug",          style = "popin 92%" })
hl.animation({ leaf = "windowsOut",    enabled = true,  speed = 2.2,  bezier = "driftingLeaf", style = "popin 94%" })
hl.animation({ leaf = "fadeIn",        enabled = true,  speed = 2.4,  bezier = "almostLinear" })
hl.animation({ leaf = "fadeOut",       enabled = true,  speed = 2,    bezier = "almostLinear" })
hl.animation({ leaf = "fade",          enabled = true,  speed = 3.03, bezier = "quick" })
hl.animation({ leaf = "layers",        enabled = true,  speed = 3.81, bezier = "pourOver" })
hl.animation({ leaf = "layersIn",      enabled = true,  speed = 3.4,  bezier = "pourOver",     style = "fade" })
hl.animation({ leaf = "layersOut",     enabled = true,  speed = 1.8,  bezier = "linear",       style = "fade" })
hl.animation({ leaf = "fadeLayersIn",  enabled = true,  speed = 1.79, bezier = "almostLinear" })
hl.animation({ leaf = "fadeLayersOut", enabled = true,  speed = 1.39, bezier = "almostLinear" })
hl.animation({ leaf = "workspaces",    enabled = true,  speed = 2.4,  bezier = "driftingLeaf", style = "fade" })
hl.animation({ leaf = "workspacesIn",  enabled = true,  speed = 1.6,  bezier = "driftingLeaf", style = "fade" })
hl.animation({ leaf = "workspacesOut", enabled = true,  speed = 2.4,  bezier = "driftingLeaf", style = "fade" })
hl.animation({ leaf = "zoomFactor",    enabled = true,  speed = 7,    bezier = "quick" })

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
