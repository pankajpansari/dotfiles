#!/bin/bash

echo -e "Starting quick setup..."

apt update && apt install vim zsh git tmux

echo -e "Installing Oh My Zsh..."
sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)" "" --unattended
chsh -s "$(which zsh)"

# Get the absolute path of the current directory (where the repo is)
DOTFILES_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"

echo -e "Installing Oh My Zsh plugins + themes..."
mkdir -p /workspace/.oh-my-zsh/custom/plugins /workspace/.oh-my-zsh/custom/themes

git clone https://github.com/zsh-users/zsh-autosuggestions /workspace/.oh-my-zsh/custom/plugins/zsh-autosuggestions
git clone https://github.com/zsh-users/zsh-syntax-highlighting.git /workspace/.oh-my-zsh/custom/plugins/zsh-syntax-highlighting
git clone --depth=1 https://github.com/romkatv/powerlevel10k.git /workspace/.oh-my-zsh/custom/themes/powerlevel10k

echo "Adding symlinks..."
# Link from the persistent workspace to the ephemeral home dir
ln -sf "$DOTFILES_DIR/vimrc" /workspace/.vimrc
ln -sf "$DOTFILES_DIR/gitconfig" /workspace/.gitconfig
ln -sf "$DOTFILES_DIR/zshrc" /workspace/.zshrc
ln -sf "$DOTFILES_DIR/tmux.conf" /workspace/.tmux.conf

echo "Setup complete. Please restart your shell."
