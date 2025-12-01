#!/usr/bin/env bash
# setup.sh
# Purpose: Full setup script to install tools, backup old configs, and symlink new
# configs from the .dotfiles directory using GNU Stow.

set -euo pipefail

# --- Configuration ---
DOTFILES_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)" # Get the absolute path to the dotfiles directory
BACKUP_DIR="${HOME}/.dotfiles_backup_$(date +%Y%m%d%H%M%S)"  # Backup dir with timestamp.

echo "=================================================="
echo "⚡ Starting Dotfiles Setup ⚡"
echo "--------------------------------------------------"
echo "[*] Dotfiles source directory: ${DOTFILES_DIR}"
echo "[*] Backup directory:          ${BACKUP_DIR}"

# --- Helper Functions ---

# Function to safely backup a file/dir/symlink before creating a new symlink.
backup_if_exists() {
    local target="$1"
    if [ -e "${target}" ] || [ -L "${target}" ]; then
        echo "   -> Backing up ${target} -> ${BACKUP_DIR}"
        mv "${target}" "${BACKUP_DIR}/"
    fi
}

# --- Installation ---

echo "--------------------------------------------------"
echo "[*] Installing Homebrew and Core Tools..."

if ! command -v brew >/dev/null 2>&1; then
    echo "    -> Installing Homebrew..."
    /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
fi

echo "    -> Installing core tools (stow, starship, nushell, tmux, neovim)..."
brew install stow starship nushell tmux neovim || true

# --- Backup ---

echo "--------------------------------------------------"
echo "[*] Creating Backup Directory and Pre-Stow Backups..."
mkdir -p "${BACKUP_DIR}"

# Backup files that Stow will try to link
backup_if_exists "${HOME}/.zshrc"
backup_if_exists "${HOME}/.tmux.conf"
backup_if_exists "${HOME}/.vimrc"

# --- Linking (Stow for Simple Links) ---

echo "--------------------------------------------------"
echo "[*] Linking $HOME files using GNU Stow..."

# These packages have files named exactly as they should appear in $HOME (.zshrc, .tmux.conf, etc.)
STOW_PACKAGES=("zshenv" "zsh" "tmux" "vim" "starship" "nushell") 

for package in "${STOW_PACKAGES[@]}"; do
    if [ -d "$DOTFILES_DIR/$package" ]; then
        echo "  -> Stowing package: ${package}"
        # Execute stow from the parent directory of the packages
        (
            cd "$DOTFILES_DIR"
            stow -v "$package"
        )
    else
        echo "⚠️  Stow package directory not found: ${package}. Skipping."
    fi
done

echo "--------------------------------------------------"
echo "✅ Dotfiles Setup Complete!"
echo "   - Backup of old files is in: ${BACKUP_DIR}"
echo "   - Open a **NEW TERMINAL** to apply your Zsh and Starship config."
echo "   - Run 'nu' to try Nushell."
echo "=================================================="
