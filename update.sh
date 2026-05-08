#!/usr/bin/env bash
set -e

DOTFILES_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo "==> Updating dotfiles..."
echo ""

# Pull latest changes from remote
echo "==> Pulling latest changes..."
git -C "$DOTFILES_DIR" pull

# Sync Brewfile with currently installed packages
echo ""
echo "==> Syncing Brewfile..."
brew bundle dump --file="$DOTFILES_DIR/Brewfile" --force

# Install anything in Brewfile not yet on this machine
echo ""
echo "==> Installing missing packages from Brewfile..."
brew bundle --file="$DOTFILES_DIR/Brewfile"

# Commit and push if Brewfile changed
if ! git -C "$DOTFILES_DIR" diff --quiet Brewfile; then
    echo ""
    echo "==> Brewfile changed, committing..."
    git -C "$DOTFILES_DIR" add Brewfile
    git -C "$DOTFILES_DIR" commit -m "update Brewfile"
    git -C "$DOTFILES_DIR" push
else
    echo ""
    echo "==> Brewfile unchanged, nothing to commit."
fi

echo ""
echo "==> Done."
