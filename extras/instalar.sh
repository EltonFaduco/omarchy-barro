#!/usr/bin/env bash
# Extras Barro: bloqueio com relógio, notificações a deslizar, fundido lento e terminal.
# Uso: extras/instalar.sh [terminal|bloqueio|avisos|fundo ...]   (sem nada: todos)
# Desfazer: extras/remover.sh. Nunca substitui uma cópia tua de uma peça do Omarchy.
set -euo pipefail
raiz="$(cd "$(dirname "$0")" && pwd)"
plugins="$HOME/.config/omarchy/plugins"

# O omarchy-shell demora a recarregar depois de cada cópia: esperar antes de pedir a seguinte.
esperar() {
  local i
  for i in {1..60}; do
    omarchy-shell shell ping >/dev/null 2>&1 && return 0
    sleep 1
  done
  echo "O omarchy-shell não responde. Corre: omarchy restart shell" >&2
  return 1
}

peca() {
  local nome=$1 pasta="$plugins/${USER}.$1"
  if [[ -e $pasta ]]; then
    [[ -e $pasta/.barro ]] && echo "Já aplicado: $nome" || echo "Saltado: já tens a tua própria cópia em $pasta"
    return
  fi
  esperar
  omarchy plugin clone "omarchy.$nome" >/dev/null
  if python3 -I "$raiz/pecas.py" "$nome" "$pasta"; then
    touch "$pasta/.barro"
    echo "Aplicado: $nome"
    sleep 3
  else
    omarchy plugin remove "${USER}.$nome" --yes
    return 1
  fi
}

terminal() {
  local destino="$HOME/.config/barro" f rc
  mkdir -p "$destino"
  for f in barro.sh starship.toml fastfetch.jsonc; do
    [[ -e $destino/$f ]] && cp "$destino/$f" "$destino/$f.anterior"
    cp "$raiz/terminal/$f" "$destino/$f"
  done
  for rc in "$HOME/.zshrc" "$HOME/.bashrc"; do
    [[ -f $rc ]] || continue
    grep -qF '.config/barro/barro.sh' "$rc" && continue
    cp "$rc" "$rc.antes-do-barro"
    printf '\n[ -r "$HOME/.config/barro/barro.sh" ] && . "$HOME/.config/barro/barro.sh" # Barro\n' >> "$rc"
  done
  echo "Aplicado: terminal (abre uma janela nova)"
}

(( $# )) || set -- terminal bloqueio avisos fundo
for x in "$@"; do
  case $x in
    terminal) terminal ;;
    bloqueio) peca lock ;;
    avisos) peca notifications ;;
    fundo) peca background ;;
    *) echo "Desconhecido: $x" >&2; exit 1 ;;
  esac
done
omarchy restart shell
