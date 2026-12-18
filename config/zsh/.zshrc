precmd() {
  if [[ "$PWD" == "$HOME" ]]; then
    PROMPT="%B%F{white}❯%f%b "
  else
    PROMPT="%F{12}%~%f %B%F{white}❯%f%b "
  fi
}
