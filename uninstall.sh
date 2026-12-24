#!/usr/bin/env bash
set -euo pipefail

bin_dir="${XDG_BIN_HOME:-$HOME/.local/bin}"
variables_file="${XDG_CONFIG_HOME:-$HOME/.config}/hypr/custom/variables.lua"
start_marker="-- BEGIN kitty-random-background"
end_marker="-- END kitty-random-background"

if [[ -f "$variables_file" ]] && grep -Fq "$start_marker" "$variables_file"; then
    awk -v start="$start_marker" -v end="$end_marker" '
        index($0, start) { removing = 1; next }
        index($0, end) { removing = 0; next }
        !removing { print }
    ' "$variables_file" > "$variables_file.tmp"
    mv "$variables_file.tmp" "$variables_file"
fi

rm -f "$bin_dir/kitty-random-bg"
printf 'Desinstalado. Recarga Hyprland con: hyprctl reload\n'
