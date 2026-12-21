#!/usr/bin/env bash
# Instala os temas Barro. Com --horas liga também a troca de fundo pela hora.
# Nada é apagado: uma versão anterior é guardada em ~/.config/omarchy/themes-antigos/.
set -euo pipefail
raiz="$(cd "$(dirname "$0")" && pwd)"
destino="$HOME/.config/omarchy/themes"
antigos="$HOME/.config/omarchy/themes-antigos/$(date +%Y%m%d-%H%M%S-%N)"
[[ ${1:-} == "" || ${1:-} == "--horas" ]] || { echo "Uso: ./install.sh [--horas]" >&2; exit 1; }
mkdir -p "$destino"
for t in barro-noite barro-cal; do
  if [[ -e "$destino/$t" ]]; then
    mkdir -p "$antigos"; mv "$destino/$t" "$antigos/"
    echo "Versão anterior guardada em $antigos/$t"
  fi
  cp -R "$raiz/themes/$t" "$destino/$t"
  echo "Instalado: $t"
done
if [[ ${1:-} == "--horas" ]]; then
  install -Dm755 "$raiz/bin/barro-hora" "$HOME/.local/bin/barro-hora"
  install -Dm644 -t "$HOME/.config/systemd/user" "$raiz"/systemd/barro-hora.{service,timer}
  systemctl --user daemon-reload
  systemctl --user enable --now barro-hora.timer
  echo "Troca pela hora ligada."
fi
echo 'Para aplicar: omarchy theme set "Barro Noite"'
