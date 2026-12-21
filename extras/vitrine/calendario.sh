#!/usr/bin/env bash
# Fotografa o calendário aberto à mão: em cada tema tens 8 segundos para clicar na data da barra.
set -euo pipefail
saida="$HOME/Pictures/barro-vitrine"; mkdir -p "$saida"
estado="$HOME/.local/state/omarchy/current"
tema_antes=$(cat "$estado/theme.name")
espaco_antes=$(hyprctl activeworkspace -j | jq -r .id)
repor() {
  omarchy theme set "$tema_antes" >/dev/null 2>&1 || true
  hyprctl dispatch "hl.dsp.focus({ workspace = \"$espaco_antes\" })" >/dev/null || true
}
trap repor EXIT
hyprctl dispatch 'hl.dsp.focus({ workspace = "9" })' >/dev/null

for tema in noite cal; do
  omarchy theme set "Barro ${tema^}" >/dev/null; sleep 4
  momento=noite; [[ $tema == cal ]] && momento=manha
  omarchy theme bg set "$(find -L "$estado/theme/backgrounds" -name "*-$momento.jpg" | head -n 1)"
  sleep 3
  omarchy notification send -t 2000 "Barro $tema" "Clica agora na data, no meio da barra" >/dev/null
  sleep 8
  grim -o "$(hyprctl monitors -j | jq -r '.[] | select(.focused) | .name')" "$saida/$tema-6-calendario.png"
  echo "captura: $tema-6-calendario"
  omarchy notification send -t 1500 "Feito" "Fecha o calendário com Esc" >/dev/null
  sleep 5
done
