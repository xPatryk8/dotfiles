All config that I need.
I use stow for managing symlinks.

The project has ./symlink.sh script that symlinks files in top folder
and use stow to manage .config and .local. **This script is not fully tested.**

## Programs that have configs
- neovim
- tmux
- hyprland
- kitty
- noctalia
- bash

### Program that have configs, but I'm not using it more
- rofi
- wezterm
- swaync
- waybar

These programs are ignored by stow and by script.

## Installation

1. Clone the repository and install:

``` bash
    git clone https://github.com/xPatryk8/dotfiles ~/dotfiles
    cd ~/dotfiles
    stow . 
```
