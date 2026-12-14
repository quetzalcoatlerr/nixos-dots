# --- General ---
alias lg="lazygit"
alias ld="lazydocker"
alias ..="cd .."

mkcd () {
  mkdir -p "$1" && cd "$1"
}

alias rebuild="sudo nixos-rebuild switch --flake ~/.dotfiles/#laptop"

# --- Zellij ---
alias zls="zellij ls"
alias zmain="zellij attach -c main"

# --- Oh My Posh ---
#eval "$(oh-my-posh init bash)"
