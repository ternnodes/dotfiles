#!/bin/sh
set -eu
D="$(cd "$(dirname "$0")" && pwd)"
ln -sf "$D/.zshrc" "$HOME/.zshrc"
ln -sf "$D/tmux.conf" "$HOME/.tmux.conf"
[ "${1:-}" = "--no-nvim" ] || ln -sfn "$D/nvim" "$HOME/.config/nvim"
echo done

