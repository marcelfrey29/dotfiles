#!/usr/bin/env bash

# Setup the Dotfiles in 'dotfiles' mode: Full OS Setup with Marcel-specific configurations.

OS="$(uname -s)"
echo "Setting up Dotfiles in 'full-os' (Marcel-specific) mode for Platform '$OS'."

# Basic Full OS Setup
(./install-full-os.sh)

# Copy files that are added to the PATH
mkdir -p ~/.bin/marcelfrey29
rsync -vrh --exclude ".DS_Store" --exclude "*.img*" ./bin/personal ~/.bin/marcelfrey29/

# Init Home
init-home.sh

echo "Dotfiles setup complete."
