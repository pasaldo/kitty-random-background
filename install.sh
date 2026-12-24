#!/usr/bin/env bash
set -euo pipefail

repo_dir="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
bin_dir="${XDG_BIN_HOME:-$HOME/.local/bin}"
hypr_custom_dir="${XDG_CONFIG_HOME:-$HOME/.config}/hypr/custom"
variables_file="$hypr_custom_dir/variables.lua"
launcher="$bin_dir/kitty-random-bg"
raw_base_url="${KITTY_RANDOM_BG_RAW_BASE_URL:-https://raw.githubusercontent.com/USUARIO/REPOSITORIO/main}"
start_marker="-- BEGIN kitty-random-background"
end_marker="-- END kitty-random-background"

if ! command -v kitty >/dev/null 2>&1; then
    printf 'Error: no se encontró kitty en PATH.\n' >&2
    exit 1
fi

mkdir -p "$bin_dir" "$hypr_custom_dir"
background_dir="${KITTY_RANDOM_BG_DIR:-$HOME/Imágenes/background kitty}"
mkdir -p "$background_dir"
if [[ -f "$repo_dir/bin/kitty-random-bg" ]]; then
    install -m 0755 "$repo_dir/bin/kitty-random-bg" "$launcher"
else
    if [[ "$raw_base_url" == *USUARIO/REPOSITORIO* ]]; then
        printf 'Configura KITTY_RANDOM_BG_RAW_BASE_URL con la URL raw del repositorio publicado.\n' >&2
        exit 1
    fi
    curl -fsSL "$raw_base_url/bin/kitty-random-bg" -o "$launcher"
    chmod 0755 "$launcher"
fi

if [[ -f "$variables_file" ]] && grep -Fq "$start_marker" "$variables_file"; then
    printf 'La integración ya existe en %s; no se modificó.\n' "$variables_file"
else
    if [[ ! -e "$variables_file" ]]; then
        : > "$variables_file"
    fi
    cat >> "$variables_file" <<EOF

$start_marker
terminal = "$launcher"
$end_marker
EOF
fi

printf '\nInstalado: %s\n' "$launcher"
printf 'Atajo de Hyprland configurado mediante: %s\n' "$variables_file"
printf 'Recarga Hyprland con: hyprctl reload\n'
printf 'Carpeta de fondos creada/verificada: %s\n' "$background_dir"
printf 'Copia imágenes JPG, JPEG, PNG o WebP en esa carpeta.\n'
