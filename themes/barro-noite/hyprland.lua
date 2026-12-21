-- Barro: janelas. As tuas escolhas em ~/.config/hypr/looknfeel.lua mandam sobre estas.
local active = { colors = { "rgba(f8c795ff)", "rgba(c25a26ee)" }, angle = 45 }
local inactive = "rgba(4a3d3366)"

hl.config({
  general = {
    gaps_in = 6,
    gaps_out = 14,
    border_size = 2,
    col = { active_border = active, inactive_border = inactive },
  },
  group = {
    col = { border_active = active, border_inactive = inactive },
  },
  decoration = {
    rounding = 10,
    dim_inactive = true,
    dim_strength = 0.16,
    -- Holofote: halo de luz só na janela activa.
    glow = {
      enabled = true,
      range = 14,
      render_power = 3,
      color = "rgba(f4a26180)",
      color_inactive = "rgba(00000000)",
    },
    -- Vidro fosco leve: o desfoque do papel de parede é calculado uma vez e reaproveitado.
    blur = {
      enabled = true,
      size = 10,
      passes = 3,
      new_optimizations = true,
      xray = true,
      noise = 0.05,
      contrast = 0.9,
      brightness = 0.82,
      vibrancy = 0.2,
    },
    shadow = {
      enabled = true,
      range = 28,
      render_power = 3,
      color = "rgba(000000b3)",
      color_inactive = "rgba(00000066)",
    },
  },
})

-- Só os terminais ficam translúcidos; navegador, fotos e vídeo mantêm as cores fiéis.
o.transparent_window({ tag = "terminal" }, "0.92 0.87")

-- Barra, menus e avisos em vidro. ignore_alpha deixa o véu dos menus sem desfoque.
hl.layer_rule({ match = { namespace = "omarchy-bar" }, blur = true, ignore_alpha = 0.5 })
hl.layer_rule({
  match = { namespace = "^(omarchy-menu|omarchy-clipboard|omarchy-emojis|omarchy-keyboard-panel|omarchy-notifications|omarchy-osd)$" },
  blur = true,
  ignore_alpha = 0.72,
})

-- Movimento de cinema com molas, como nos sistemas da Apple: rigidez dá velocidade, amortecimento trava o salto.
-- A velocidade é em décimos de segundo.
hl.curve("barroMola", { type = "spring", mass = 1, stiffness = 140, damping = 18 })
hl.curve("barroDeslize", { type = "spring", mass = 1, stiffness = 110, damping = 20 })
hl.curve("barroAssentar", { type = "bezier", points = { { 0.16, 1 }, { 0.3, 1 } } })
hl.curve("barroSair", { type = "bezier", points = { { 0.3, 0 }, { 0.2, 1 } } })

-- Abrir cresce de 60% e assenta com um leve balanço; fechar recua e desvanece.
hl.animation({ leaf = "windows", enabled = true, speed = 6, spring = "barroMola" })
hl.animation({ leaf = "windowsIn", enabled = true, speed = 6, spring = "barroMola", style = "popin 60%" })
hl.animation({ leaf = "windowsOut", enabled = true, speed = 4, bezier = "barroSair", style = "popin 65%" })
hl.animation({ leaf = "windowsMove", enabled = true, speed = 6, spring = "barroMola" })
hl.animation({ leaf = "fadeIn", enabled = true, speed = 4, bezier = "barroAssentar" })
hl.animation({ leaf = "fadeOut", enabled = true, speed = 3.5, bezier = "barroSair" })
hl.animation({ leaf = "border", enabled = true, speed = 6, bezier = "barroAssentar" })

-- Espaços de trabalho deslizam inteiros, como no Mac.
hl.animation({ leaf = "workspaces", enabled = true, speed = 6, spring = "barroDeslize", style = "slide" })

-- A luz passa de uma janela para a outra ao mudar o foco.
for _, leaf in ipairs({ "fadeGlow", "fadeDim", "fadeShadow" }) do
  hl.animation({ leaf = leaf, enabled = true, speed = 4.5, bezier = "barroAssentar" })
end
