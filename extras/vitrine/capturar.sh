#!/usr/bin/env bash
# Tira as capturas para a vitrine, num espaço de trabalho vazio. Não mexas no rato nem no teclado (cerca de 1 minuto).
set -euo pipefail
so=${1:-}
aqui="$(cd "$(dirname "$0")" && pwd)"
saida="$HOME/Pictures/barro-vitrine"; mkdir -p "$saida"
estado="$HOME/.local/state/omarchy/current"
tema_antes=$(cat "$estado/theme.name")
espaco_antes=$(hyprctl activeworkspace -j | jq -r .id)
ecra=$(hyprctl monitors -j | jq -r '.[] | select(.focused) | .name')
pids=()

fechar() { for p in "${pids[@]}"; do kill "$p" 2>/dev/null || true; done; pids=(); }
repor() {
  fechar
  omarchy-shell lock hidePreview >/dev/null 2>&1 || true
  omarchy-shell crmne.omacal close >/dev/null 2>&1 || true
  omarchy menu close >/dev/null 2>&1 || true
  omarchy theme set "$tema_antes" >/dev/null 2>&1 || true
  hyprctl dispatch "hl.dsp.focus({ workspace = \"$espaco_antes\" })" >/dev/null || true
}
trap repor EXIT

# Com um argumento (ex.: calendario) só grava as capturas com esse nome.
foto() { [[ -n $so && $1 != *"$so" ]] && return 0; sleep "${2:-2}"; grim -o "$ecra" "$saida/$1.png"; echo "captura: $1"; }
read -r lw lh mx my < <(hyprctl monitors -j | jq -r '.[] | select(.focused) | "\(.width/.scale|floor) \(.height/.scale|floor) \(.x) \(.y)"')

lua() { hyprctl dispatch "$1" >/dev/null; }
# Abre um terminal flutuante e coloca-o na metade esquerda (1) ou direita (2).
terminal() {
  foot --app-id=org.omarchy.terminal -o 'main.font=JetBrainsMono Nerd Font:size=12' -e bash "$aqui/cena.sh" "$1" >/dev/null 2>&1 &
  local pid=$! w=$((lw * 44 / 100)) h=$((lh * 58 / 100)) x
  pids+=("$pid"); sleep 1.2
  x=$((mx + lw * 4 / 100 + ($1 - 1) * lw * 48 / 100))
  lua "hl.dsp.window.float({ action = \"on\", window = \"pid:$pid\" })"
  lua "hl.dsp.window.resize({ x = $w, y = $h, window = \"pid:$pid\" })"
  lua "hl.dsp.window.move({ x = $x, y = $((my + lh * 22 / 100)), window = \"pid:$pid\" })"
}

hyprctl dispatch 'hl.dsp.focus({ workspace = "9" })' >/dev/null
[[ $(hyprctl activeworkspace -j | jq .windows) == 0 ]] || { echo "O espaço de trabalho 9 tem janelas. Fecha-as e repete." >&2; exit 1; }

for tema in noite cal; do
  omarchy theme set "Barro ${tema^}" >/dev/null; sleep 4
  momento=noite; [[ $tema == cal ]] && momento=manha
  omarchy theme bg set "$(find -L "$estado/theme/backgrounds" -name "*-$momento.jpg" | head -n 1)"
  foto "$tema-1-fundo" 4
  terminal 1; terminal 2
  foto "$tema-2-terminais" 3
  omarchy menu summon >/dev/null; foto "$tema-3-menu"; omarchy menu close >/dev/null
  omarchy notification send "Barro" "A tua casa está a ser pintada." >/dev/null; foto "$tema-4-aviso" 1.5
  fechar; sleep 6
  if omarchy-shell shell toggle crmne.omacal >/dev/null 2>&1; then
    sleep 2
    hyprctl layers | grep -q omarchy-keyboard-panel || echo "AVISO: o calendário não abriu ($tema)" >&2
    foto "$tema-6-calendario" 1
    omarchy-shell shell toggle crmne.omacal >/dev/null; sleep 1
  fi
  omarchy-shell omarchy.dock apps >/dev/null 2>&1 && { foto "$tema-7-aplicativos" 2.5; omarchy-shell omarchy.dock apps >/dev/null; sleep 1; }
  omarchy-shell lock preview >/dev/null; foto "$tema-5-bloqueio" 3; omarchy-shell lock hidePreview >/dev/null
  sleep 1
done
echo "Feito. Capturas em $saida"
