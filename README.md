# dotfiles

Dotfiles for MacBook setup (New Company).

## Contents

| Category | Tools |
|---|---|
| Package manager | Homebrew |
| DevOps | Go, Node.js, AWS CLI, Docker CLI, Docker Compose, Docker Buildx, kubectl, kubectx, Visual Studio Code, WezTerm, Oh My Zsh, Claude Code, OrbStack |
| Default | Google Chrome |

## Structure

```
.
├── Brewfile      # brew packages (formulae & casks)
├── install.sh    # bootstrap script
├── wezterm/.wezterm.lua  # WezTerm config (symlinked to ~/.wezterm.lua)
└── zsh/.zshrc    # zsh + oh-my-zsh config (symlinked to ~/.zshrc)
```

## Usage

```bash
git clone <repo-url> ~/dotfiles
cd ~/dotfiles
./install.sh
```

The script will:
1. Install Xcode Command Line Tools (if missing)
2. Install Homebrew (if missing)
3. Install all packages in `Brewfile` via `brew bundle`
4. Install Oh My Zsh
5. Symlink `zsh/.zshrc` → `~/.zshrc` and `wezterm/.wezterm.lua` → `~/.wezterm.lua` (existing files are backed up automatically)
6. Set zsh as the default shell

The script is safe to re-run (idempotent).

## Adding packages

Edit `Brewfile`, then run:

```bash
brew bundle --file=./Brewfile
```

## Local configuration

Put personal config/secrets in `~/.zshrc.local` — it is loaded automatically and is not part of this repo.
