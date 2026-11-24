#!/usr/bin/env bash

# Setup the Dotfiles in 'dotfiles' mode: A lightweight Devcontainer-optimized installation.

OS="$(uname -s)"
echo "Setting up Dotfiles in 'dotfiles' mode for Platform '$OS'."

# Platform Specific Installation & Configuration
case "$OS" in
    Darwin)
        (cd ./homebrew ; ./install.sh)
        ;;
    Linux)
        (cd ./linux ; ./install.sh)
        ;;
    *)
        echo "Error: Unsupported Platform '$OS'. Only Darwin (macOS) and Linux are supported."
        exit 1
        ;;
esac

# Home
rsync -vrh --exclude ".DS_Store" ./home/ ~

# Copy files that are added to the PATH
mkdir -p ~/.bin/marcelfrey29
rsync -vrh --exclude ".DS_Store" --exclude "*.img*" ./bin/public ~/.bin/marcelfrey29/

# Reload terminal config
if [ -n "$ZSH_VERSION" ]; then
    # Running in zsh
    [ -f ~/.zshrc ] && source ~/.zshrc
elif [ -n "$BASH_VERSION" ]; then
    # Running in bash
    [ -f ~/.bashrc ] && source ~/.bashrc
fi

echo "Dotfiles setup complete."
