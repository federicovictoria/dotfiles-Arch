#!/usr/bin/env bash
# Menú de sesión para Waybar: apagar, bloquear, suspender y cerrar sesión.
#
# Se abre con una configuración y unos estilos PROPIOS de wofi:
#   ~/.config/wofi/powermenu/config
#   ~/.config/wofi/powermenu/style.css
#
# Uso:
#   powermenu.sh          -> abre el menú (lo lanza el módulo custom/power)

set -euo pipefail

WOFI_CONF="$HOME/.config/wofi/powermenu/config"
WOFI_STYLE="$HOME/.config/wofi/powermenu/style.css"

# Iconos Nerd Font / Font Awesome, escritos como escapes para no depender
# de la codificación del archivo:
#   power_off / lock / moon (suspender) / sign-out
ICON_POWER=$'\uf011'
ICON_LOCK=$'\uf023'
ICON_SUSPEND=$'\uf186'
ICON_LOGOUT=$'\uf08b'

# Colores de cada acción (paleta Tokyo Night usada en el resto de los dotfiles)
COLOR_POWER="#f7768e"    # rojo    -> apagar
COLOR_LOCK="#7aa2f7"     # azul    -> bloquear
COLOR_SUSPEND="#e0af68"  # ámbar   -> suspender
COLOR_LOGOUT="#bb9af7"   # violeta -> cerrar sesión

notify() {
    notify-send "Menú de sesión" "$1" -u critical >/dev/null 2>&1 || true
}

for file in "$WOFI_CONF" "$WOFI_STYLE"; do
    if [[ ! -r "$file" ]]; then
        notify "No se encontró $file"
        exit 1
    fi
done

# La opción elegida llega con el markup pango y el icono dentro; el case de
# abajo solo compara el texto visible (coincidencia por subcadena).
selected="$(
    printf '%s\n' \
        "<span color='$COLOR_POWER'>$ICON_POWER</span>  Apagar" \
        "<span color='$COLOR_LOCK'>$ICON_LOCK</span>  Bloquear" \
        "<span color='$COLOR_SUSPEND'>$ICON_SUSPEND</span>  Suspender" \
        "<span color='$COLOR_LOGOUT'>$ICON_LOGOUT</span>  Cerrar sesión" |
        wofi --dmenu \
            --conf "$WOFI_CONF" \
            --style "$WOFI_STYLE" \
            --prompt "¿Qué quieres hacer?" \
            --cache-file /dev/null
)" || exit 0

[[ -n "$selected" ]] || exit 0

action="$(printf '%s' "$selected" | sed -e 's/<[^>]*>//g')"

case "$action" in
    *"Apagar"*)
        systemctl poweroff || notify "No se pudo apagar el equipo"
        ;;
    *"Bloquear"*)
        # setsid -f: hyprlock se lanza desacoplado para no bloquear a Waybar
        setsid -f hyprlock >/dev/null 2>&1 || notify "No se pudo bloquear la sesión"
        ;;
    *"Suspender"*)
        systemctl suspend || notify "No se pudo suspender el equipo"
        ;;
    *"Cerrar sesión"*)
        hyprctl dispatch exit || notify "No se pudo cerrar la sesión"
        ;;
    *)
        exit 0
        ;;
esac
