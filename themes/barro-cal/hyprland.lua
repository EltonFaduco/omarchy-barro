-- Barro: janelas. As tuas escolhas em ~/.config/hypr/looknfeel.lua mandam sobre estas.
local active = { colors = { "rgba(c2602aff)", "rgba(7a2f12ee)" }, angle = 45 }
local inactive = "rgba(a7968255)"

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
    dim_strength = 0.03,
    -- Vidro fosco leve: o desfoque do papel de parede é calculado uma vez e reaproveitado.
    blur = {
      enabled = true,
      size = 10,
      passes = 3,
      new_optimizations = true,
      xray = true,
      noise = 0.05,
      contrast = 0.9,
      brightness = 1.05,
      vibrancy = 0.2,
    },
    shadow = {
      enabled = true,
      range = 28,
      render_power = 3,
      color = "rgba(3b261540)",
      color_inactive = "rgba(3b261522)",
    },
  },
})

-- Só os terminais ficam translúcidos; navegador, fotos e vídeo mantêm as cores fiéis.
o.transparent_window({ tag = "terminal" }, "0.95 0.91")

-- Barra, menus e avisos em vidro. ignore_alpha deixa o véu dos menus sem desfoque.
hl.layer_rule({ match = { namespace = "omarchy-bar" }, blur = true, ignore_alpha = 0.5 })
hl.layer_rule({
  match = { namespace = "^(omarchy-menu|omarchy-clipboard|omarchy-emojis|omarchy-keyboard-panel|omarchy-notifications|omarchy-osd)$" },
  blur = true,
  ignore_alpha = 0.72,
})
