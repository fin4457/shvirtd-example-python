#!/bin/bash
set -e

REPO_URL="https://github.com/fin4457/shvirtd-example-python.git"
TARGET_DIR="/opt/shvirtd-example-python"

sudo rm -rf "$TARGET_DIR"
sudo git clone "$REPO_URL" "$TARGET_DIR"

cd "$TARGET_DIR"
sudo docker compose up -d --build
sudo docker compose ps
