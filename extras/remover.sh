#!/usr/bin/env bash
# Desfaz os extras: repõe as peças do Omarchy e tira a linha do terminal.
set -euo pipefail
for nome in lock notifications background; do
  pasta="$HOME/.config/omarchy/plugins/${USER}.$nome"
  # Instalação interrompida: o original ficou desligado e a cópia não existe. Recriar para poder remover.
  if [[ ! -e $pasta ]] && grep -qF "\"${USER}.$nome\"" "$HOME/.config/omarchy/shell.json"; then
    omarchy plugin clone "omarchy.$nome" >/dev/null && touch "$pasta/.barro"
    sleep 3
  fi
  if [[ -e $pasta/.barro ]]; then
    omarchy plugin remove "${USER}.$nome" --yes
    sleep 3
  fi
done
for rc in "$HOME/.zshrc" "$HOME/.bashrc"; do
  [[ -f $rc ]] && sed -i '/\.config\/barro\/barro\.sh.*# Barro$/d' "$rc"
done
omarchy restart shell
echo "Extras removidos."
