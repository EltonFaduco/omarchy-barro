#!/usr/bin/env bash
# Desinstala o Barro. Os temas não são apagados: vão para ~/.config/omarchy/themes-antigos/.
# Com --horas desliga só a troca de fundo pela hora e deixa o resto.
set -euo pipefail
raiz="$(cd "$(dirname "$0")" && pwd)"
[[ ${1:-} == "" || ${1:-} == "--horas" ]] || { echo "Uso: ./uninstall.sh [--horas]" >&2; exit 1; }

systemctl --user disable --now barro-hora.timer 2>/dev/null || true
rm -f "$HOME/.local/bin/barro-hora" "$HOME/.local/state/barro-hora" \
  "$HOME/.config/systemd/user/barro-hora.service" "$HOME/.config/systemd/user/barro-hora.timer"
systemctl --user daemon-reload
echo "Troca pela hora desligada."
[[ ${1:-} == "--horas" ]] && exit 0

# Extras: só corre o removedor se algum estiver instalado.
if compgen -G "$HOME/.config/omarchy/plugins/$USER.*/.barro" >/dev/null ||
  grep -qs '\.config/barro/barro\.sh.*# Barro$' "$HOME/.zshrc" "$HOME/.bashrc"; then
  "$raiz/extras/remover.sh"
fi

# Sair do Barro antes de o tirar da lista.
if grep -qs '^barro-' "$HOME/.local/state/omarchy/current/theme.name"; then
  omarchy theme set "Tokyo Night" ||
    { echo "Não consegui mudar de tema. Escolhe outro no menu do Omarchy e corre ./uninstall.sh de novo." >&2; exit 1; }
fi

antigos="$HOME/.config/omarchy/themes-antigos/$(date +%Y%m%d-%H%M%S-%N)"
for pasta in "$HOME/.config/omarchy/themes/barro-noite" "$HOME/.config/omarchy/themes/barro-cal" "$HOME/.config/barro"; do
  [[ -e $pasta ]] || continue
  mkdir -p "$antigos"; mv "$pasta" "$antigos/"
done
[[ -d $antigos ]] && echo "Barro desinstalado. Uma cópia ficou em $antigos" || echo "O Barro já não estava instalado."
