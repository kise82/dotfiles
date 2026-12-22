kg() {
  local seed repeat
  IFS= read -r seed || return 1
  IFS= read -r repeat || return 1
  [[ "$seed" != "$repeat" ]] && { clear_clipboard; return 1; }
  { printf "$seed" | keegen ${LONG:+--long} "${KEYFILE:-$HOME/Documents/main.kf}"; } || clear_clipboard
}

raw_kg() {
  keegen ${LONG:+--long} "${KEYFILE:-$HOME/Documents/main.kf}" || clear_clipboard
}

enc() {
  openssl enc -aes-256-cbc -iter 12657 -a -pass file:"${SECRET:-$HOME/Documents/secret.key}" -in "$1"
}

dec() {
  openssl enc -d -aes-256-cbc -iter 12657 -a -pass file:"${SECRET:-$HOME/Documents/secret.key}" -in "$1"
}

alias gh-auth='printf '\''0 kise82 ssh gh-auth'\'' | raw_kg; ssh-add "$HOME/.ssh/gh-auth"'
alias gh-sign='printf '\''0 kise82 ssh gh-sign'\'' | raw_kg; ssh-add "$HOME/.ssh/gh-sign"'

[[ -z "$(command -v hx)" ]] && alias hx='helix'

# Utils

clear_clipboard() {
  printf '\x1B]52;c;\x07'
}
