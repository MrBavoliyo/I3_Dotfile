This repository contains configuration files for a customized i3wm environment on CachyOS. It is designed for high performance, utilizing a tiling window manager and GPU-accelerated terminal workflows.
System Components

    Operating System: CachyOS (Arch Linux-based)

    Window Manager: i3wm

    Shell: Zsh with Powerlevel10k integration

    Terminal Emulator: Alacritty

    Fetch Utility: Anifetch (configured for GIF support)

The .zshrc is configured with Powerlevel10k instant prompt to minimize terminal startup latency. It includes custom environment variables for the default terminal and path exports for local binaries.
installation

    Clone the repository to your local machine:
    Bash

git clone https://github.com/MrBavoliyo/I3_Dotfile

Symlink the configuration files to your home directory:
Bash

ln -s ~/I3_Dotfile/.zshrc ~/.zshrc

Ensure dependencies (i3, alacritty, zsh, xclip, python-anifetch) are installed via pacman.
