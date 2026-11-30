kg() {
  local seed repeat
  IFS= read -r seed || return 1
  IFS= read -r repeat || return 1
  [[ "$seed" != "$repeat" ]] && return 1
  printf "$seed" | keegen "${KEYFILE:-$HOME/Documents/main.kf}" | wl-copy
}

enc() {
  openssl enc -aes-256-cbc -iter 12657 -a -pass file:"${SECRET:-$HOME/Documents/secret.key}" -in "$1"
}

dec() {
  openssl enc -d -aes-256-cbc -iter 12657 -a -pass file:"${SECRET:-$HOME/Documents/secret.key}" -in "$1"
}

alias gh-auth='echo -n '\''0 kise82 ssh gh-auth'\'' | kg; ssh-add "$HOME/.ssh/gh-auth"'
alias gh-sign='echo -n '\''0 kise82 ssh gh-sign'\'' | kg; ssh-add "$HOME/.ssh/gh-sign"'

[[ -z "$(command -v hx)" ]] && alias hx='helix'
