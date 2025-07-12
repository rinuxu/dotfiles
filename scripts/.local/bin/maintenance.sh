#!/bin/env bash
set -euo pipefail

echo "Upgrading system..."
sudo pacman -Syu
yay -Syu

echo "Cleaning pacman cache..."
sudo paccache -r

echo "Removing orphan packages..."
sudo pacman -Rns $(pacman -Qdtq) || echo "No orphan packages found. Skipping..."


echo "Cleaning home cache..."
rm -rf /home/rafa/.cache/*

echo "Cleaning system logs..."
sudo journalctl --vacuum-time=7d

# Ensure setting my layout to spanish
setxkbmap es
