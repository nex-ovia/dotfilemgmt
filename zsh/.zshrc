# .zshrc
# Purpose: Interactive zsh configuration hosting Starship and basic UX.

# ---- History settings ----
setopt HIST_IGNORE_DUPS HIST_IGNORE_SPACE SHARE_HISTORY
HISTSIZE=50000
SAVEHIST=50000

# ---- Completion & keybindings ----
#autoload -Uz compinit
#compinit                              # Initialize completion system.

# ---- Completion & keybindings (Guarded for Interactive Shell) ----
if [[ -o interactive ]]; then
    autoload -Uz compinit
    compinit
fi

bindkey -e                            # Use emacs-style keybindings by default.
#bindkey -v  # Use vi-style keybindings (Vim mode) by default.
# Enable Zsh history search in vi mode (use k/j to cycle through history)
#bindkey '^[[A' history-beginning-search-backward
#bindkey '^[[B' history-beginning-search-forward


# ---- PATH basics ----
export PATH="${HOME}/.local/bin:${PATH}"

# Homebrew integration (Apple Silicon / Intel).
#if [ -d "/opt/homebrew/bin" ]; then
#  eval "$(/opt/homebrew/bin/brew shellenv)"
#elif [ -d "/usr/local/bin" ]; then
#  eval "$(/usr/local/bin/brew shellenv)"
#fi

# Homebrew integration (Apple Silicon / Intel) - ONLY RUN INTERACTIVELY.
if [[ -o interactive ]]; then
    if [ -d "/opt/homebrew/bin" ]; then
        eval "$(/opt/homebrew/bin/brew shellenv)"
    elif [ -d "/usr/local/bin" ]; then
        eval "$(/usr/local/bin/brew shellenv)"
    fi
fi

# ---- Language runtimes ----
# Python
if command -v python3 >/dev/null 2>&1; then
  alias python="python3"
  PYTHON_PATH="$(python3 -c 'import sys,os; print(os.path.dirname(sys.executable))' 2>/dev/null)"
  if [ -d "${PYTHON_PATH}" ]; then
    export PATH="${PYTHON_PATH}:${PATH}"
  fi
fi

# Node via NVM (optional; will do nothing if NVM isn't installed).
export NVM_DIR="${HOME}/.nvm"
if [ -s "${NVM_DIR}/nvm.sh" ]; then
  . "${NVM_DIR}/nvm.sh"
  [ -s "${NVM_DIR}/bash_completion" ] && . "${NVM_DIR}/bash_completion"
fi

# ---- Aliases ----
alias ls="ls -G"
alias ll="ls -lah"
alias k="kubectl"
alias tf="terraform"
alias gs="git status -sb"
alias ..="cd .."
alias ...="cd ../.."

# ---- Starship prompt ----
# This is the only prompt logic; theme/color is entirely in starship.toml.
if command -v starship >/dev/null 2>&1; then
  eval "$(starship init zsh)"
fi

