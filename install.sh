#!/bin/bash
echo "Installing dotfiles..."

DOTFILES="$(cd "$(dirname "$0")" && pwd)"

mkdir -p ~/.config/{quickshell,hypr,alacritty,fastfetch}
mkdir -p ~/scripts

cp -r "$DOTFILES/quickshell/"* ~/.config/quickshell/
cp -r "$DOTFILES/hypr/"* ~/.config/hypr/
cp -r "$DOTFILES/alacritty/"* ~/.config/alacritty/
cp -r "$DOTFILES/fastfetch/"* ~/.config/fastfetch/
cp "$DOTFILES/scripts/set-wallpaper.sh" ~/scripts/
chmod +x ~/scripts/set-wallpaper.sh

echo "Done. Restart Quickshell with: qs"
