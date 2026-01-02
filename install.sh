#!/bin/bash
# Complete System Restore Script

echo "--- Installing Essential Packages ---"
# Added i3 and polybar to the install list
sudo pacman -S --needed alacritty i3-wm polybar stow git base-devel

# Install yay
if ! command -v yay &> /dev/null; then
    echo "Installing yay..."
    git clone https://aur.archlinux.org/yay.git /tmp/yay
    cd /tmp/yay && makepkg -si && cd -
fi

echo "--- Linking Configs ---"
cd ~/dotfiles
stow alacritty
stow i3       # Added this
stow polybar  # Added this

# Copying back non-config tools
cp -r ~/dotfiles/anifetch ~/

echo "--- System Ready ---"
