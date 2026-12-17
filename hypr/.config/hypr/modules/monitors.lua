-- Tela do notebook
hl.monitor({
    output   = "eDP-1",
    mode     = "preferred",
    position = "auto",
    scale    = "auto",
})

-- Qualquer HDMI/DisplayPort plugado espelha o notebook (mesmo workspace,
-- Firefox e abas) em vez de virar uma tela nova vazia.
for _, out in ipairs({ "HDMI-A-1", "HDMI-A-2", "HDMI-A-3", "DP-1", "DP-2" }) do
    hl.monitor({
        output   = out,
        mode     = "preferred",
        position = "auto",
        scale    = "auto",
        mirror   = "eDP-1",
    })
end

-- Qualquer outra saída desconhecida
hl.monitor({
    output   = "",
    mode     = "preferred",
    position = "auto",
    scale    = "auto",
})
