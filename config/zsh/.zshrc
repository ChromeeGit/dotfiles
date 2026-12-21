precmd() {
  local nl=$'\n'
  if [[ -z "$_prompt_started" ]]; then
    nl=""
    _prompt_started=1
  fi
  if [[ "$PWD" == "$HOME" ]]; then
    PROMPT="${nl}%B%F{#ffffff}❯%f%b "
  else
    local path_color="" key="" val=""
    if [[ -r "$HOME/.config/kitty/skwd-colors.conf" ]]; then
      while read -r key val _ || [[ -n "$key" ]]; do
        if [[ "$key" == "selection_background" ]]; then
          path_color="$val"
          break
        fi
      done < "$HOME/.config/kitty/skwd-colors.conf"
    fi
    PROMPT="${nl}%F{${path_color:-12}}%~%f %B%F{#ffffff}❯%f%b "
  fi
}
