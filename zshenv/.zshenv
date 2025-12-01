# .zshenv
# Purpose: Minimal, always-loaded zsh config. Keep very small.

export ZDOTDIR="${HOME}"                   # Ensure other zsh files are read from $HOME.


# Environment selector file, you can extend later (personal/work, etc.).
SHELL_ENV_FILE="${HOME}/.shell_env"
if [ ! -f "${SHELL_ENV_FILE}" ]; then
  echo "ENVIRONMENT=personal" > "${SHELL_ENV_FILE}"
fi
source "${SHELL_ENV_FILE}"

