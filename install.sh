#!/bin/bash
# Complete System Restore Script

echo "--- Installing Essential Packages ---"
sudo pacman -S --needed alacritty stow git base-devel

# Install yay (since it's in your system root)
if ! command -v yay &> /dev/null; then
    echo "Installing yay..."
    git clone https://aur.archlinux.org/yay.git /tmp/yay
    cd /tmp/yay && makepkg -si && cd -
fi

echo "--- Linking Configs ---"
cd ~/dotfiles
stow alacritty
# Copying back non-config tools
cp -r ~/dotfiles/anifetch ~/

echo "--- System Ready ---"