# 🚀 Dotfiles - Configuration Management with Stow

This repository contains my personal shell and application configuration files, managed exclusively by the `setup.sh` script and **GNU Stow**. The structure ensures all files are linked correctly, supporting both standard `$HOME` files (like `.zshrc`) and nested `~/.config` files (like `starship.toml`).

## 📦 Repository Structure

The entire repository uses the **GNU Stow package structure**. The nesting within the `starship` and `nushell` directories ensures the symlinks are correctly created in the `~/.config` directory.

| Directory | Content | Target Link Location | Stow Method |
| :--- | :--- | :--- | :--- |
| `zshenv/` | `.zshenv` | `~/.zshenv` | **Stow** |
| `zsh/` | `.zshrc` | `~/.zshrc` | **Stow** |
| `tmux/` | `.tmux.conf` | `~/.tmux.conf` | **Stow** |
| `vim/` | `.vimrc` | `~/.vimrc` | **Stow** |
| `starship/` | `.config/starship.toml` | `~/.config/starship.toml` | **Stow** |
| `nushell/` | `.config/nushell/...` | `~/.config/nushell/...` | **Stow** |

-----

## ⚙️ Installation

The `setup.sh` script is idempotent (safe to run multiple times) and automates the entire process: tool installation, backup, and symlinking.

### Requirements

  * **macOS** or **Linux** (using `bash`, `curl`, and Homebrew).
  * Font installed at system level - [FiraMono nerd Font](https://www.nerdfonts.com/font-downloads) Starship uses it in the current configuration for theme.

### Steps

1.  **Clone the Repository:**

    ```bash
    git clone git@github.com:nex-ovia/dotfilemgmt.git ~/.dotfiles
    cd ~/.dotfiles
    ```

2.  **Run the Setup Script:**

    ```bash
    ./setup.sh
    ```

### What `setup.sh` Does:

1.  **Installs Homebrew** (if missing).
2.  **Installs Core Tools:** `stow`, `starship`, `nushell`, `tmux`, `neovim`.
3.  **Backs Up** any existing files that would conflict with the symlinks into a timestamped directory (`~/.dotfiles_backup_...`).
4.  **Stows ALL Packages:** Iterates through the packages (`zshenv`, `zsh`, `tmux`, `vim`, `starship`, `nushell`) and creates all necessary symlinks directly into your `$HOME` directory.

-----

## 🛠️ Maintenance & Cleanup

### Unstowing Packages

To remove all configurations linked by Stow (e.g., if you are uninstalling the dotfiles):

```bash
cd ~/.dotfiles
stow -D zshenv zsh tmux vim starship nushell
```

-----

## 🖥️ Usage

### Zsh / Starship

The highly customized **Starship** prompt will automatically load in Zsh.

  * **Environment Switching:** The `~/.zshenv` file sets up the initial `$ENVIRONMENT` variable (defaulting to `personal`). You can switch environments by modifying the `~/.shell_env` file.

### Nushell

You can launch Nushell, and it will use the same **Starship** prompt theme via the linked configuration files.

  * **Launch:** Run `nu`
  * **Set as Default Shell:**
  
    ```bash
    chsh -s $(which nu)
    ```
