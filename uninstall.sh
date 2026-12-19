#!/usr/bin/env bash
set -euo pipefail
dest="$HOME/.local/share/L4D2LocalCoop-0.8.0"
printf 'Remove Steam launch options for Left 4 Dead 2 first.\n'
read -r -p "Remove $dest? [y/N] " answer
[[ "$answer" == y || "$answer" == Y ]] || exit 0
rm -rf -- "$dest"
