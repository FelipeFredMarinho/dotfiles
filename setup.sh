#!/bin/sh

DOTFILES_DIR="$HOME/.config/dotfiles"

mkdir -p "$HOME/.config"

echo "Iniciando a criação dos links simbólicos..."

for dir in "$DOTFILES_DIR"/*; do
  ln -sfv "$dir" "$HOME/.config/$(basename $dir)"
done

echo "Links simbólicos criados com sucesso!"
