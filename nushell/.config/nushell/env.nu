# env.nu
# Purpose: Environment variables and path setup for Nushell.

let-env PATH = ($env.PATH | split row (char esep) | prepend $"($env.HOME)/.local/bin" | uniq)

# You can also bring in ENVIRONMENT if you want to use it in Nu later.
if ("ENVIRONMENT" in $env) == false {
  let-env ENVIRONMENT = "personal"
}

