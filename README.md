# DevOps Training

## Project Description

This project contains a Bash script for automatic Docker installation on Ubuntu Server 24.04 LTS.

## Requirements

- Ubuntu Server 24.04 LTS
- Internet connection
- Sudo privileges

## Installation

Run the script with:

```bash
chmod +x install-docker.sh
sudo ./install-docker.sh
```

## Installed Components

- Docker Engine
- Docker CLI
- containerd
- Docker Buildx
- Docker Compose

## Verification

Check Docker version:

```bash
sudo docker version
```

Check Docker Compose:

```bash
sudo docker compose version
```

Check Docker service:

```bash
sudo systemctl status docker
```

## Author

DevOps Training Project
