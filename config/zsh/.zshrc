precmd() {
  [[ -r "$HOME/.cache/skwd-wall-v2/zsh-colors.zsh" ]] && source "$HOME/.cache/skwd-wall-v2/zsh-colors.zsh"
  local nl=$'\n'
  if [[ -z "$_prompt_started" ]]; then
    nl=""
    _prompt_started=1
  fi
  if [[ "$PWD" == "$HOME" ]]; then
    PROMPT="${nl}%B%F{#ffffff}❯%f%b "
  else
    PROMPT="${nl}%F{${SKWD_PRIMARY:-12}}%~%f %B%F{#ffffff}❯%f%b "
  fi
}

autoload -Uz add-zle-hook-widget

_collapse_prompt_newline() {
  if [[ "$PROMPT" == $'\n'* ]]; then
    PROMPT="${PROMPT#$'\n'}"
    zle .reset-prompt
  fi
}
add-zle-hook-widget line-finish _collapse_prompt_newline
