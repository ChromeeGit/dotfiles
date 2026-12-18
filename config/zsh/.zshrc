precmd() {
  [[ -r "$HOME/.cache/skwd-wall-v2/zsh-colors.zsh" ]] && source "$HOME/.cache/skwd-wall-v2/zsh-colors.zsh"

  if [[ "$PWD" == "$HOME" ]]; then
    PROMPT=$'\n'"%B%F{#ffffff}❯%f%b "
  else
    PROMPT=$'\n'"%F{${SKWD_PRIMARY:-12}}%~%f %B%F{#ffffff}❯%f%b "
  fi
}
