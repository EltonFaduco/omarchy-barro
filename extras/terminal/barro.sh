# Barro: saudação e linha de comandos. Serve para zsh e bash.
export STARSHIP_CONFIG="$HOME/.config/barro/starship.toml"

if [[ $- == *i* && -z ${BARRO_SAUDOU:-} && ${COLUMNS:-80} -ge 60 ]]; then
  export BARRO_SAUDOU=1
  _barro_h=$((10#$(date +%H)))
  if (( _barro_h >= 6 && _barro_h < 12 )); then _barro_s="Bom dia"
  elif (( _barro_h >= 12 && _barro_h < 18 )); then _barro_s="Boa tarde"
  else _barro_s="Boa noite"
  fi
  printf '\n  \033[1;33m%s, %s.\033[0m \033[2mA tua casa está a ser pintada.\033[0m\n\n' "$_barro_s" "$USER"
  command -v fastfetch >/dev/null && fastfetch -c "$HOME/.config/barro/fastfetch.jsonc"
  unset _barro_h _barro_s
fi
