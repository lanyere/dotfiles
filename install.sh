#!/bin/bash

# Install stow if not installed
if ! command -v stow &> /dev/null; then
    echo "Installing stow..."
    brew install stow
fi

# Clone dotfiles if not already in place
if [ ! -d ~/.dotfiles ]; then
    git clone https://github.com/lanyere/dotfiles.git ~/.dotfiles
fi

# Stow all configs
cd ~/.dotfiles
stow nvim
stow alacritty
stow tmux
stow zsh

echo "Dotfiles installed successfully!"
