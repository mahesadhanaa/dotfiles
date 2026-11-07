#!/usr/bin/env bash
# ==========================================
# MacBook bootstrap script
# Usage: ./install.sh
# ==========================================
set -euo pipefail

DOTFILES_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

info()  { printf "\033[1;34m==>\033[0m %s\n" "$*"; }
ok()    { printf "\033[1;32m✔\033[0m  %s\n" "$*"; }

# ---------- 1. Xcode Command Line Tools ----------
if ! xcode-select -p >/dev/null 2>&1; then
  info "Installing Xcode Command Line Tools..."
  xcode-select --install
  echo "Finish installing Command Line Tools, then re-run this script."
  exit 1
fi
ok "Xcode Command Line Tools"

# ---------- 2. Homebrew ----------
if ! command -v brew >/dev/null 2>&1; then
  info "Installing Homebrew..."
  /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
fi
# Load brew into PATH (Apple Silicon / Intel)
if [[ -x /opt/homebrew/bin/brew ]]; then
  eval "$(/opt/homebrew/bin/brew shellenv)"
elif [[ -x /usr/local/bin/brew ]]; then
  eval "$(/usr/local/bin/brew shellenv)"
fi
ok "Homebrew $(brew --version | head -1)"

# ---------- 3. Brew packages ----------
info "Installing packages from Brewfile..."
brew update
brew bundle --file="$DOTFILES_DIR/Brewfile"
ok "Brew packages"

# ---------- 4. Oh My Zsh ----------
if [[ ! -d "$HOME/.oh-my-zsh" ]]; then
  info "Installing Oh My Zsh..."
  RUNZSH=no CHSH=no KEEP_ZSHRC=yes \
    sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"
fi
ok "Oh My Zsh"

# ---------- 5. Symlink dotfiles ----------
link() {
  local src="$1" dst="$2"
  if [[ -e "$dst" && ! -L "$dst" ]]; then
    mv "$dst" "$dst.backup.$(date +%Y%m%d%H%M%S)"
    info "Backup $dst"
  fi
  ln -sfn "$src" "$dst"
  ok "Linked $dst -> $src"
}

link "$DOTFILES_DIR/zsh/.zshrc" "$HOME/.zshrc"
link "$DOTFILES_DIR/wezterm/.wezterm.lua" "$HOME/.wezterm.lua"

# ---------- 6. Default shell ----------
if [[ "$SHELL" != "$(command -v zsh)" ]]; then
  info "Setting zsh as default shell..."
  chsh -s "$(command -v zsh)"
fi

echo
ok "Setup complete! Open a new terminal (WezTerm) to load the configuration."
