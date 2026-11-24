#!/usr/bin/env bash

# Create an SSH Key Pair and add the public key to a remote machine for passwordless SSH access.
# If the key pair already exists, it will be reused. Otherwise, a new key pair will be created.
#
# The SSH Config of the host should include the following line: `IdentityFile ~/.ssh/remote-machines`
# 
# Login with: `ssh -i ./remote-machines '<user>@<ip>'`

echo "[INFO] Adding SSH Key to Remote Machine..."

# Create Key Pair if it doesn't exist.
keyPath=".ssh/"
cd # Navigate home
mkdir -p $keyPath
cd $keyPath

fileName="remote-machines"
if ! [ -f "$fileName" ]; then
    echo "[INFO] Creating new SSH key pair..."
    ssh-keygen -t rsa -b 4096 -C "Remote Machine Access" -f $fileName
    echo "[INFO] Created new SSH key pair."

    # Add to Keychain
    echo "[INFO] Adding SSH Key to System Keychain..."
    ssh-add -K $piName
    echo "[INFO] Adding SSH Key."

    # Append SSH Config File
    echo "[INFO] Appending SSH Config file..."
    echo "IdentityFile ~/.ssh/$fileName" >> config
    echo "[INFO] Updated SSH Config."
else
    echo "[INFO] SSH key pair already exists."
fi

# Configuration Data
echo -n "IP Address of the Remote Machine: "
read remoteIp;
echo -n "Remote Username ($remoteIp): "
read remoteUser;

# Copy
echo "[INFO] Coping SSH Public Key to Remote $remoteIp..."
ssh-copy-id -i "$fileName.pub" $remoteUser@$remoteIp
echo "[INFO] Copied SSH Key."

# Finish
echo "[INFO] Added SSH Key to Remote Machine."
