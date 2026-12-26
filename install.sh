#!/bin/zsh
set -e

echo "Setting up dotfiles..."

# Copy scripts to ~/.local/bin
mkdir -p ~/.local/bin
cp bin/cpp-new ~/.local/bin/
chmod +x ~/.local/bin/cpp-new
cp bin/tag_projects.sh ~/.local/bin/
chmod +x ~/.local/bin/tag_projects.sh

echo "Done!"

# Symlink .zshrc
ln -sf ~/dotfiles/.zshrc ~/.zshrc
