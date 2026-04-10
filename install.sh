#!/bin/bash

set -e

PACKAGES=(
  fd
  go
  gofumpt
  gopls
  hclfmt
  lua-language-server
  neovim
  ripgrep
  rubocop
  ruff
  shfmt
  stylua
  terraform
  terraform-ls
  tflint
  tree-sitter
  uv
)

UV_TOOLS=(
  pyright
)

brew install "${PACKAGES[@]}"
brew upgrade "${PACKAGES[@]}"

for tool in "${UV_TOOLS[@]}"; do
  uv tool install "$tool" || uv tool upgrade "$tool"
done

npm install -g dockerfile-language-server-nodejs yaml-language-server typescript typescript-language-server prettier

# Clone nvim config
NVIM_CONFIG="${XDG_CONFIG_HOME:-$HOME/.config}/nvim"
if [ -d "$NVIM_CONFIG" ]; then
  echo "Neovim config already exists at $NVIM_CONFIG — skipping clone"
else
  git clone https://github.com/dml/dotfiles "$NVIM_CONFIG"
fi
