#!/usr/bin/env bash
set -e

DOTFILES_DIR="$HOME/Documents/configs_fedora"

echo "Bootstrapping Fedora setup..."

# -------------------------------
if [ ! -d "$DOTFILES_DIR" ]; then
  echo " Dotfiles directory not found: $DOTFILES_DIR"
  exit 1
fi

# -------------------------------
echo "Updating system..."
sudo dnf update -y

# -------------------------------
echo " Installing packages..."
sudo dnf install -y \
  git \
  docker-cli \
  docker-compose \
  awscli2 \
  terraform \
  python3 \
  python3-pip \
  vim-enhanced \
  nano \
  fastfetch \
  btop \
  curl \
  localstack \
  kitty \
  code

# -------------------------------
# Enable & start Docker
# -------------------------------
echo "🐳 Enabling Docker..."
sudo systemctl enable docker --now
sudo usermod -aG docker "$USER"


echo "Creating config directories..."
mkdir -p ~/.config/kitty
mkdir -p ~/.config/fastfetch
mkdir -p ~/.config/Code/User

echo "Symlinking dotfiles..."

ln -sf "$DOTFILES_DIR/bash/.bashrc" ~/.bashrc
ln -sf "$DOTFILES_DIR/git/.gitconfig" ~/.gitconfig
ln -sf "$DOTFILES_DIR/kitty/kitty.conf" ~/.config/kitty/kitty.conf
ln -sf "$DOTFILES_DIR/fastfetch/config.jsonc" ~/.config/fastfetch/config.jsonc
ln -sf "$DOTFILES_DIR/code/settings.json" ~/.config/Code/User/settings.json

echo "♻️ Reloading shell..."
source ~/.bashrc || true

echo "initialization complete..."
echo "Log out & log back in for Docker group changes to apply."
echo "Fedora is now READY"

