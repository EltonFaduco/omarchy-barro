#!/usr/bin/env bash
# O que aparece nos terminais das capturas. Só mostra coisas do próprio projecto.
cd "$(dirname "$0")/../.." || exit
prompt() { printf '\033[2m╭─ \033[0m\033[1;33m~/barro\033[0m \033[3;32m· main\033[0m\n\033[2m╰─\033[0m\033[1;33m◆\033[0m %s\n' "$1"; }
clear
if [[ $1 == 1 ]]; then
  printf '\n  \033[1;33mOlá.\033[0m \033[2mA tua casa está a ser pintada.\033[0m\n\n'
  fastfetch -c extras/terminal/fastfetch.jsonc
  echo; prompt ""
else
  prompt "ls themes/barro-noite"; ls --color=always themes/barro-noite; echo
  prompt "cat themes/barro-cal/colors.toml"; head -n 14 themes/barro-cal/colors.toml; echo
  prompt ""
fi
sleep 600
