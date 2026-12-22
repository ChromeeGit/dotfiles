precmd() {
  local nl=$'\n'
  if [[ -z "$_prompt_started" ]]; then
    nl=""
    _prompt_started=1
  fi
  if [[ "$PWD" == "$HOME" ]]; then
    PROMPT="${nl}%B%F{#ffffff}❯%f%b "
  else
    PROMPT="${nl}%F{12}%~%f %B%F{#ffffff}❯%f%b "
  fi
}
