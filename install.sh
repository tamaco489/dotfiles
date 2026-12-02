#!/bin/bash

set -e

DOTFILES="$(cd "$(dirname "$0")" && pwd)"

mkdir -p ~/.config ~/.claude "$HOME/Library/Application Support/com.mitchellh.ghostty"

ln -sf "$DOTFILES/zsh/.zshrc" ~/.zshrc
ln -sf "$DOTFILES/nvim" ~/.config/nvim
ln -sf "$DOTFILES/git/.gitconfig" ~/.gitconfig
ln -sf "$DOTFILES/starship/starship.toml" ~/.config/starship.toml
ln -sf "$DOTFILES/ghostty/config.ghostty" "$HOME/Library/Application Support/com.mitchellh.ghostty/config.ghostty"
ln -sf "$DOTFILES/claude/statusline-command.sh" ~/.claude/statusline-command.sh

echo "done."
