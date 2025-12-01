# config.nu
# Purpose: Nushell configuration, loading Starship as the prompt.

# Ensure the starship init script exists and is sourced.
# This follows the documented pattern for 3rd party prompts.
# Docs: https://www.nushell.sh/book/3rdpartyprompts.html
let starship_init = (starship init nu | save --force ($nu.config-path | path join "starship.nu"))
use $starship_init

# Basic Nushell preferences.
let-env config = ($env.config | default {} | merge {
  show_banner: false,
  completions: {
    case_sensitive: false
    algorithm: "fuzzy"
  }
})

# Ensure TERM is set so tools like tmux work correctly.
if ("TERM" in $env) == false or ($env.TERM | is-empty) {
  let-env TERM = "xterm-256color"
}
