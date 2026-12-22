# .bashrc

# Source global definitions
if [ -f /etc/bashrc ]; then
    . /etc/bashrc
fi

# User specific environment
if ! [[ "$PATH" =~ "$HOME/.local/bin:$HOME/bin:" ]]; then
    PATH="$HOME/.local/bin:$HOME/bin:$PATH"
fi

export PATH

# User specific aliases and functions
if [ -d ~/.bashrc.d ]; then
    for rc in ~/.bashrc.d/*; do
        if [ -f "$rc" ]; then
            . "$rc"
        fi
    done
fi

export EDITOR='nvim'
export VISUAL='nvim'

alias 'ls'='ls -h -o --color=auto'
alias 'update-dnf'='sudo dnf update'
alias 'update-flatpak'='flatpak update'
alias 'update-all'='update-dnf && update-flatpak'

unset rc
