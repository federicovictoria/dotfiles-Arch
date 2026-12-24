#!/usr/bin/env bash
# Cambia el idioma y la variante de teclado de Hyprland.
#
# Uso:
#   input.sh status language   -> estado para el módulo de Waybar
#   input.sh status keyboard   -> estado para el módulo de Waybar
#   input.sh menu language     -> menú para elegir idioma
#   input.sh menu keyboard     -> menú para elegir variante de teclado

set -euo pipefail

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd -P)"
HYPR_DIR="$(cd -- "$SCRIPT_DIR/.." && pwd -P)"
INPUT_FILE="$HYPR_DIR/modules/input.lua"

WAYBAR_SIGNAL=8
WOFI_TOP_OFFSET=44

notify() {
    notify-send "Idioma y teclado" "$1" >/dev/null 2>&1 || true
}

json_escape() {
    printf '%s' "$1" | sed -e 's/\\/\\\\/g' -e 's/"/\\"/g' -e 's/\t/\\t/g'
}

print_json() {
    local text tooltip class
    text=" $(json_escape "$1")"
    tooltip=" $(json_escape "$2 ")"
    class=" $(json_escape "$3") "
    printf '{"text":"%s","tooltip":"%s","class":"%s"}\n' "$text" "$tooltip" "$class"
}

read_current() {
    CURRENT_LAYOUT="$(sed -nE 's/^[[:space:]]*kb_layout[[:space:]]*=[[:space:]]*"([^"]*)".*/\1/p' "$INPUT_FILE" | head -n 1)"
    CURRENT_VARIANT="$(sed -nE 's/^[[:space:]]*kb_variant[[:space:]]*=[[:space:]]*"([^"]*)".*/\1/p' "$INPUT_FILE" | head -n 1)"
    CURRENT_LAYOUT="${CURRENT_LAYOUT:-us}"
}

# Catálogo de teclados populares:
#   layout | variant | etiqueta para el menú | etiqueta corta para Waybar
keyboard_catalog() {
    cat <<'EOF'
us|altgr-intl|Inglés (US) — AltGr internacional|US AltGr
us||Inglés (US) — estándar|US
latam||Español (Latinoamérica)|LatAm
es||Español (España)|España
EOF
}

keyboard_field() {
    local layout="$1"
    local variant="$2"
    local field="$3"
    keyboard_catalog | awk -F '|' -v l="$layout" -v v="$variant" -v f="$field" '
        $1 == l && $2 == v { print $f; exit }
    '
}

language_of_layout() {
    case "$1" in
        us) printf 'en' ;;
        es|latam) printf 'es' ;;
        *) printf '%s' "$1" ;;
    esac
}

# Reescribe kb_layout y kb_variant dentro de input.lua conservando el resto.
update_input() {
    local layout="$1"
    local variant="$2"
    local tmp

    tmp="$(mktemp "${INPUT_FILE}.XXXXXX")"

    if ! awk -v layout="$layout" -v variant="$variant" '
        BEGIN { layout_set = 0; variant_set = 0 }
        /^[[:space:]]*kb_layout[[:space:]]*=/ && !layout_set {
            match($0, /^[[:space:]]*/)
            indent = substr($0, 1, RLENGTH)
            print indent "kb_layout = \"" layout "\","
            layout_set = 1
            next
        }
        /^[[:space:]]*kb_variant[[:space:]]*=/ && !variant_set {
            match($0, /^[[:space:]]*/)
            indent = substr($0, 1, RLENGTH)
            print indent "kb_variant = \"" variant "\","
            variant_set = 1
            next
        }
        { print }
        END { if (!layout_set || !variant_set) exit 2 }
    ' "$INPUT_FILE" > "$tmp"; then
        rm -f "$tmp"
        notify "No se pudo actualizar input.lua"
        exit 1
    fi

    chmod --reference="$INPUT_FILE" "$tmp"
    mv "$tmp" "$INPUT_FILE"
}

refresh_waybar() {
    pkill -RTMIN+"$WAYBAR_SIGNAL" -x waybar >/dev/null 2>&1 || true
}

apply_selection() {
    local layout="$1"
    local variant="$2"

    read_current

    if [[ "$layout" == "$CURRENT_LAYOUT" && "$variant" == "$CURRENT_VARIANT" ]]; then
        refresh_waybar
        exit 0
    fi

    update_input "$layout" "$variant"

    if ! hyprctl reload >/dev/null 2>&1; then
        notify "No se pudo recargar Hyprland"
        exit 1
    fi

    refresh_waybar
}

select_language() {
    read_current

    local label_es="Español"
    local label_en="English"
    local display_es="$label_es"
    local display_en="$label_en"
    local current_lang selected target_lang target_layout target_variant

    current_lang="$(language_of_layout "$CURRENT_LAYOUT")"

    if [[ "$current_lang" == "es" ]]; then
        display_es="● $label_es"
    elif [[ "$current_lang" == "en" ]]; then
        display_en="● $label_en"
    fi

    selected="$(
        printf '%s\n%s\n' "$display_es" "$display_en" |
            wofi --dmenu \
                --location top \
                --yoffset "$WOFI_TOP_OFFSET" \
                --width 360 \
                --height 140 \
                --prompt "Selecciona el idioma" \
                --cache-file /dev/null
    )" || exit 0

    [[ -n "$selected" ]] || exit 0

    target_lang=""
    case "${selected#● }" in
        "$label_es") target_lang="es" ;;
        "$label_en") target_lang="en" ;;
    esac
    [[ -n "$target_lang" ]] || exit 0

    # Si ya estamos en ese idioma, no cambiamos el teclado actual.
    if [[ "$target_lang" == "$current_lang" ]]; then
        refresh_waybar
        exit 0
    fi

    case "$target_lang" in
        es)
            target_layout="latam"
            target_variant=""
            ;;
        en)
            target_layout="us"
            target_variant="altgr-intl"
            ;;
    esac

    apply_selection "$target_layout" "$target_variant"
}

select_keyboard() {
    read_current

    local -a entries=()
    local -a labels=()
    local -a metas=()
    local entry l v label short marker selected="" i

    mapfile -t entries < <(keyboard_catalog)

    for entry in "${entries[@]}"; do
        IFS='|' read -r l v label short <<< "$entry"
        [[ -n "$l" && -n "${label:-}" ]] || continue

        marker=""
        if [[ "$l" == "$CURRENT_LAYOUT" && "$v" == "$CURRENT_VARIANT" ]]; then
            marker="● "
        fi

        labels+=("${marker}${label}")
        metas+=("${l}|${v}")
    done

    selected="$(
        printf '%s\n' "${labels[@]}" |
            wofi --dmenu \
                --location top \
                --yoffset "$WOFI_TOP_OFFSET" \
                --width 460 \
                --height 240 \
                --prompt "Selecciona el teclado" \
                --cache-file /dev/null
    )" || exit 0

    [[ -n "$selected" ]] || exit 0

    for i in "${!labels[@]}"; do
        if [[ "${labels[$i]}" == "$selected" ]]; then
            IFS='|' read -r l v <<< "${metas[$i]}"
            apply_selection "$l" "$v"
        fi
    done
}

status_language() {
    read_current

    local text name class
    case "$CURRENT_LAYOUT" in
        us)
            text="EN"
            name="English"
            ;;
        es|latam)
            text="ES"
            name="Español"
            ;;
        *)
            text="${CURRENT_LAYOUT^^}"
            name="$CURRENT_LAYOUT"
            ;;
    esac
    class="lang-$(language_of_layout "$CURRENT_LAYOUT")"
    print_json "$text" "Idioma: $name" "$class"
}

status_keyboard() {
    read_current

    local layout="$CURRENT_LAYOUT"
    local variant="$CURRENT_VARIANT"
    local label short text tooltip class

    label="$(keyboard_field "$layout" "$variant" 3)"
    short="$(keyboard_field "$layout" "$variant" 4)"

    if [[ -n "$short" && -n "$label" ]]; then
        text="$short"
        tooltip="Teclado: $label ($layout${variant:+ $variant})"
    else
        text="${variant:-$layout}"
        tooltip="Teclado: $layout${variant:+ $variant}"
    fi

    class="kbd-$(language_of_layout "$layout")"
    print_json "$text" "$tooltip" "$class"
}

if [[ ! -r "$INPUT_FILE" ]]; then
    notify "No se encontró $INPUT_FILE"
    exit 1
fi

case "${1:-}" in
    status)
        case "${2:-}" in
            language) status_language ;;
            keyboard) status_keyboard ;;
            *) echo "Uso: $0 status {language|keyboard}" >&2; exit 1 ;;
        esac
        ;;
    menu)
        case "${2:-}" in
            language) select_language ;;
            keyboard) select_keyboard ;;
            *) echo "Uso: $0 menu {language|keyboard}" >&2; exit 1 ;;
        esac
        ;;
    *)
        echo "Uso: $0 {status|menu} {language|keyboard}" >&2
        exit 1
        ;;
esac
