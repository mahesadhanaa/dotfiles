# ==========================================
# .zshrc - managed by dotfiles
# ==========================================

# ---------- Homebrew ----------
if [[ -x /opt/homebrew/bin/brew ]]; then
  eval "$(/opt/homebrew/bin/brew shellenv)"
elif [[ -x /usr/local/bin/brew ]]; then
  eval "$(/usr/local/bin/brew shellenv)"
fi

# ---------- Oh My Zsh ----------
export ZSH="$HOME/.oh-my-zsh"
ZSH_THEME="robbyrussell"
plugins=(git golang aws docker)
source "$ZSH/oh-my-zsh.sh"

# ---------- Go ----------
export GOPATH="$HOME/go"
export PATH="$GOPATH/bin:$PATH"

# ---------- AWS ----------
# Enable AWS CLI autocompletion
autoload -Uz bashcompinit && bashcompinit
complete -C "$(command -v aws_completer)" aws

# ---------- Local overrides (not committed) ----------
[[ -f "$HOME/.zshrc.local" ]] && source "$HOME/.zshrc.local"
