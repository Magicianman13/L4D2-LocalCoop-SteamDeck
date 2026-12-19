#!/usr/bin/env bash
set -euo pipefail
cd -- "$(dirname -- "$(realpath -- "$0")")"
game="${1:-$HOME/.local/share/Steam/steamapps/common/Left 4 Dead 2}"
game=$(realpath -e -- "$game")
[[ -f "$game/left4dead2.exe" ]] || { echo 'Windows game executable missing. Force Proton in Steam first.'; exit 1; }
manifest="$PWD/payload/supported.txt"
(cd "$game"; sha256sum -c "$manifest") || { echo 'Unsupported game build; nothing installed.'; exit 1; }
dest="$HOME/.local/share/L4D2LocalCoop-0.8.0"
mkdir -p "$dest"
cp -- payload/* "$dest/"
printf 'game=Z:%s\r\n' "${game//\//\\}" > "$dest/launcher.cfg"
printf 'Installed in %s\n' "$dest"
printf 'Steam launch options (replace existing options temporarily):\n'
printf '"%s" %%command%%\n' "$dest/launch.sh"
cp -- launch.sh "$dest/launch.sh"
chmod +x "$dest/launch.sh"
