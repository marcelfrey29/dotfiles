#!/usr/bin/env bash

echo "Setting up Marcels Home Directory...."

cd ~

# Nextcloud as main data directory (synced with Nextcloud)
mkdir -p Nextcloud

# Cryptomator Mount Points
mkdir -p Cryptomator-Nextcloud-Vault

# Developer
mkdir -p Developer/Codeberg/marcelfrey29
mkdir -p Developer/GitHub/marcelfrey29
mkdir -p Developer/GitLab/marcelfrey29
mkdir -p Developer/Local/marcelfrey29
mkdir -p Developer/Playground/marcelfrey29

# Docker Volumes
# Example Mount: ~/.docker_volumes/<project>/<container>/<[...]>:/path/in/container
mkdir -p .docker_volumes

# Create directories for command history and kube config (mount points)
mkdir -p .cmd-history
mkdir -p .kube

echo "Marcels Home directory is ready."
