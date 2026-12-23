#!/usr/bin/env bash
# Selector de fondo de pantalla para Hyprland usando wofi.

set -euo pipefail

WALLPAPER_DIR="$HOME/.config/hypr/wallpapers"
HYPRPAPER_CONF="$HOME/.config/hypr/hyprpaper.conf"

if [[ ! -d "$WALLPAPER_DIR" ]]; then
    notify-send "Fondo de pantalla" "No se encontró la carpeta $WALLPAPER_DIR" >/dev/null 2>&1 || true
    exit 1
fi

# Lista las imágenes disponibles y deja que el usuario elija una con wofi.
selected="$(
    find "$WALLPAPER_DIR" -maxdepth 1 -type f \
        \( -iname '*.jpg' -o -iname '*.jpeg' -o -iname '*.png' -o -iname '*.webp' \) \
        -printf '%f\n' |
        sort -V |
        wofi --dmenu --prompt "Selecciona un fondo de pantalla" --cache-file /dev/null
)"

# Si wofi se cerró sin seleccionar nada, no hacemos cambios.
[[ -n "$selected" ]] || exit 0

wallpaper="$WALLPAPER_DIR/$selected"
config_path="~/.config/hypr/wallpapers/$selected"

if [[ ! -f "$wallpaper" ]]; then
    notify-send "Fondo de pantalla" "El archivo seleccionado no existe: $selected" >/dev/null 2>&1 || true
    exit 1
fi

# Reescribe la ruta activa dentro del bloque wallpaper de hyprpaper.conf.
tmp_conf="$(mktemp "${HYPRPAPER_CONF}.XXXXXX")"
trap 'rm -f "$tmp_conf"' EXIT

if ! awk -v wp="$config_path" '
    BEGIN { in_wallpaper = 0; path_set = 0 }
    /^[[:space:]]*wallpaper[[:space:]]*\{/ { in_wallpaper = 1 }
    in_wallpaper && /^[[:space:]]*path[[:space:]]*=/ {
        match($0, /^[[:space:]]*/)
        indent = substr($0, 1, RLENGTH)
        print indent "path = " wp
        path_set = 1
        next
    }
    in_wallpaper && /^[[:space:]]*\}/ && !path_set {
        print "    path = " wp
        path_set = 1
    }
    in_wallpaper && /^[[:space:]]*\}/ { in_wallpaper = 0 }
    { print }
    END { if (!path_set) exit 2 }
' "$HYPRPAPER_CONF" > "$tmp_conf"; then
    notify-send "Fondo de pantalla" "No se pudo actualizar hyprpaper.conf" >/dev/null 2>&1 || true
    exit 1
fi

chmod --reference="$HYPRPAPER_CONF" "$tmp_conf"
mv "$tmp_conf" "$HYPRPAPER_CONF"
trap - EXIT

# Aplica el fondo inmediatamente mediante IPC. Si hyprpaper no está activo, lo inicia.
if ! hyprctl hyprpaper wallpaper " , $wallpaper, cover" >/dev/null 2>&1; then
    if ! pgrep -x hyprpaper >/dev/null 2>&1; then
        hyprpaper >/dev/null 2>&1 &
    else
        notify-send "Fondo de pantalla" "No se pudo actualizar hyprpaper" >/dev/null 2>&1 || true
        exit 1
    fi
fi

notify-send -i "$wallpaper" "Fondo de pantalla" "Aplicado: $selected" >/dev/null 2>&1 || true
