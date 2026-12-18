-- Tela do notebook
hl.monitor({
    output   = "eDP-1",
    mode     = "preferred",
    position = "auto",
    scale    = "auto",
})

-- Qualquer HDMI/DisplayPort plugado espelha o notebook (mesmo workspace,
-- Firefox e abas) em vez de virar uma tela nova vazia.
-- Só no notebook: no desktop não existe eDP-1, e espelhar para uma saída
-- inexistente deixaria o monitor preto.
local function has_internal_panel()
    local p = io.popen("ls /sys/class/drm 2>/dev/null")
    if not p then return false end
    local found = p:read("*a"):find("eDP") ~= nil
    p:close()
    return found
end

if has_internal_panel() then
    for _, out in ipairs({ "HDMI-A-1", "HDMI-A-2", "HDMI-A-3", "DP-1", "DP-2" }) do
        hl.monitor({
            output   = out,
            mode     = "preferred",
            position = "auto",
            scale    = "auto",
            mirror   = "eDP-1",
        })
    end
end

-- Qualquer outra saída desconhecida
hl.monitor({
    output   = "",
    mode     = "preferred",
    position = "auto",
    scale    = "auto",
})
