#!/usr/bin/env bash

set -euo pipefail

if [[ "$EUID" -ne 0 ]]; then
    echo "Please run this script with sudo."
    exit 1
fi

if [[ ! -f /etc/os-release ]]; then
    echo "Cannot detect operating system."
    exit 1
fi

source /etc/os-release

if [[ "$ID" != "ubuntu" ]]; then
    echo "This script supports Ubuntu only."
    exit 1
fi

echo "Ubuntu detected: $VERSION_ID"

echo "Updating package lists..."
apt-get update

echo "Installing required packages..."
apt-get install -y ca-certificates curl
echo "Adding Docker GPG key..."

install -m 0755 -d /etc/apt/keyrings

curl -fsSL https://download.docker.com/linux/ubuntu/gpg \
    -o /etc/apt/keyrings/docker.asc

chmod a+r /etc/apt/keyrings/docker.asc
echo "Adding Docker repository..."

ARCH=$(dpkg --print-architecture)
CODENAME=$(. /etc/os-release && echo "$VERSION_CODENAME")

echo "deb [arch=$ARCH signed-by=/etc/apt/keyrings/docker.asc] https://download.docker.com/linux/ubuntu $CODENAME stable" \
    > /etc/apt/sources.list.d/docker.list
echo "Updating package lists..."
apt-get update

echo "Installing Docker..."
apt-get install -y docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin
echo "Enabling Docker service..."
systemctl enable docker
systemctl start docker

if systemctl is-active --quiet docker; then
    echo "Docker installation completed successfully!"
else
    echo "Docker service failed to start."
    exit 1
fi
