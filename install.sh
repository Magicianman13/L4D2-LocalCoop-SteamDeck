#!/usr/bin/env bash
set -euo pipefail
cd -- "$(dirname -- "$(realpath -- "$0")")"
game="${1:-$HOME/.local/share/Steam/steamapps/common/Left 4 Dead 2}"
game=$(realpath -e -- "$game")
[[ -f "$game/left4dead2.exe" ]] || { echo 'Windows game executable missing. Force Proton in Steam first.'; exit 1; }
payload=$(realpath -e -- "${2:-$PWD/payload}")
for file in supported.txt patch_spec_p4.txt L4D2LocalCoop.exe l4d2_4p_menu.vpk l4d2_4p.dll; do
  [[ -f "$payload/$file" ]] || { echo "Missing payload file: $file" >&2; exit 1; }
done
manifest="$payload/supported.txt"
(cd "$game"; sha256sum -c "$manifest") || { echo 'Unsupported game build; nothing installed.'; exit 1; }
dest="$HOME/.local/share/L4D2LocalCoop-0.8.0"
mkdir -p "$dest"
cp -- "$payload/"{supported.txt,patch_spec_p4.txt,L4D2LocalCoop.exe,l4d2_4p_menu.vpk,l4d2_4p.dll} "$dest/"
printf 'game=Z:%s\r\n' "${game//\//\\}" > "$dest/launcher.cfg"
printf 'Installed in %s\n' "$dest"
printf 'Steam launch options (replace existing options temporarily):\n'
printf '"%s" %%command%%\n' "$dest/launch.sh"
cp -- launch.sh "$dest/launch.sh"
chmod +x "$dest/launch.sh"
