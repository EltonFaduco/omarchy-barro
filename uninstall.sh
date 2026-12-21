#!/usr/bin/env bash
# Desliga a troca pela hora. Os temas ficam instalados.
set -euo pipefail
systemctl --user disable --now barro-hora.timer 2>/dev/null || true
rm -f "$HOME/.local/bin/barro-hora" "$HOME/.local/state/barro-hora" \
  "$HOME/.config/systemd/user/barro-hora.service" "$HOME/.config/systemd/user/barro-hora.timer"
systemctl --user daemon-reload
echo "Troca pela hora desligada."
