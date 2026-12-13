# Dotfiles

Personal macOS configuration and development environment setup.

## Quick Start

### Prerequisites

- macOS
- [Homebrew](https://brew.sh/)

### Installation

```bash
# Clone repository
git clone https://github.com/fmurodov/dotfiles.git ~/.dotfiles
cd ~/.dotfiles

# Link Brewfile
ln -sf ~/.dotfiles/Brewfile ~/.Brewfile

ln -sf ~/.dotfiles/.config/ghostty/config ~/.config/ghostty/config
ln -sf ~/.dotfiles/.config/zed/settings.json ~/.config/zed/settings.json

# Git and SSH (host blocks and identity stay local, see below)
mkdir -p ~/.config/git ~/.ssh/config.d
ln -sf ~/.dotfiles/.config/git/config ~/.config/git/config
ln -sf ~/.dotfiles/.config/git/ignore ~/.config/git/ignore
ln -sf ~/.dotfiles/.ssh/config ~/.ssh/config
ln -s ~/.dotfiles/.config/fish ~/.config/fish

# Install packages
brew bundle --global
```

## Local only

Not in this repo: `~/.gitconfig` (`[user]`, signing key, work `includeIf`, credential helpers,
overrides `~/.config/git/config`), `~/.ssh/config.d/*` (Host blocks), keys and `known_hosts`.

## Usage

**Install/update packages:**
```bash
brew bundle --global
```

**Cleanup unlisted packages:**
```bash
brew bundle cleanup --global
```

## What's Included

All packages documented in [Brewfile](Brewfile):
- Terminal & Shell
- CLI Tools
- Development (languages, git, editors)
- Containers & Kubernetes
- Infrastructure & Security
- Desktop Apps
- VS Code Extensions

## Resources

- [Homebrew Documentation](https://docs.brew.sh/)
- [Homebrew Bundle](https://docs.brew.sh/Brew-Bundle-and-Brewfile)
