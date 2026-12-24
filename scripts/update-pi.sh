#!/usr/bin/env bash
# Pi is installed in the user Nix profile, outside the nix-darwin flake.
set -euo pipefail

command -v nix >/dev/null
command -v pi >/dev/null

nix profile upgrade pi
# Use the updated binary even if the calling shell cached the old store path.
"$HOME/.nix-profile/bin/pi" update --extensions
"$HOME/.nix-profile/bin/pi" --version
"$HOME/.nix-profile/bin/pi" list

printf '\nRestart Pi (pi --continue) to use the updated runtime and extensions.\n'
