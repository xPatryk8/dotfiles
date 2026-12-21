#!/usr/bin/env bash
set -e

DOTFILES_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"

for file in "$DOTFILES_DIR"/.[!.]*; do
    [[ -f "$file" ]] || continue

    case "$(basename "$file")" in
        .gitignore|.stow-local-ignore|symlink.sh|.wezterm.lua) continue ;;
    esac

    ln -siv "$file" "$HOME/$(basename "$file")"
done

stow -d "$DOTFILES_DIR" -t "$HOME" .config .local
