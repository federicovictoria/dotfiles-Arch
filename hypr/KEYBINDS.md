# Esquema de atajos de teclado — Hyprland

> **Teclas permitidas:** letras (`QWERTYUIOPASDFGHJKLZXCVBNM`), números (`1234567890`),
> `SPACE`, `ENTER`, `SUPRIMIR`, **teclado numérico** y los modificadores
> `SUPER` (base), `CTRL`, `SHIFT`, `ALT`.
> Nada de flechas, teclas F, ni símbolos (`-`, `=`, `[`…).

---

## Reglas de oro (fáciles de recordar)

1. **`SUPER` + letra → función**: la letra *suena* como la función
   (**T** = Terminal, **L** = Lock, **F** = Fullscreen, **C** = Centrar…).
2. **`SUPER` + número → espacio de trabajo**: los números del teclado principal
   son los espacios 1…10.
3. **`SUPER` + `SHIFT` + … → mover / variante**: SHIFT siempre significa
   *llevar algo a otro sitio* (mover ventana al espacio, mover ventana en el
   espacio, o la variante de la función).
4. **`SUPER` + teclado numérico → direcciones**: el bloque numérico dibuja las
   flechas (4 ← 8 ↑ 2 ↓ 6 →). `CTRL` = intercambiar, `SHIFT` = mover.

---

## Mapa visual

### Teclado principal — `SUPER + …`

```
  Q        W        E         R          T         Y     U     I     O     P
 libre    libre   Archivos  Recargar  Terminal    libre  libre  libre  libre  Pseudo
                                         │
  A        S         D         F          G         H     J     K     L
 libre   Capturas  Dividir  Pantalla   Agrupar    libre  libre  libre  Bloquear
                   (split)  completa   (group)

  Z        X         C         V         B         N          M
  Zoom     Cerrar   Centrar  Flotante   libre    Siguiente   libre

  SPACE → menú de apps    ENTER → cajón (scratchpad)    SUPRIMIR → matar ventana

  SHIFT + Q → salir de Hyprland     SHIFT + E → yazi     SHIFT + P → selector de color
```

### Números → espacios de trabajo

```
  SUPER + 1..0        →  cambiar al espacio 1..10  (el 0 abre el espacio 10)
  SUPER + SHIFT + 1..0 →  mover la ventana al espacio 1..10
  SUPER + rueda        →  ciclar entre espacios (ratón)
```

### Teclado numérico — `SUPER + …`

```
   7     8     9          libre
   4     5     6          4/8/2/6 = mover el foco   (← ↑ ↓ →)
   1     2     3          SHIFT+4/8/2/6 = mover la ventana
   0     .                CTRL +4/8/2/6  = intercambiar ventanas

   KP +  → acercar lupa (con SUPER + Z para alternar la lupa)
   KP −  → alejar lupa
```

---

## Tabla completa

### Lanzadores y sesión

| Atajo | Acción | Mnemotécnico |
|---|---|---|
| `SUPER + T` | Terminal (kitty) | **T**erminal |
| `SUPER + E` | Explorador de archivos (thunar) | **E**xplorer |
| `SUPER + SHIFT + E` | yazi dentro de la terminal | archivos, variante |
| `SUPER + SPACE` | Menú de aplicaciones (wofi) | espacio → lanzador |
| `SUPER + L` | Bloquear pantalla (hyprlock) | **L**ock |
| `SUPER + R` | Recargar configuración | **R**eload |
| `SUPER + SHIFT + Q` | Salir de Hyprland | **Q**uit (SHIFT = precaución) |

### Ventanas

| Atajo | Acción | Mnemotécnico |
|---|---|---|
| `SUPER + X` | Cerrar ventana | X de cerrar |
| `SUPER + SUPRIMIR` | Matar proceso (SIGKILL, para ventanas colgadas) | suprimir = eliminar |
| `SUPER + F` | Pantalla completa | **F**ullscreen |
| `SUPER + V` | Ventana flotante on/off | **V**entana |
| `SUPER + P` | Pseudo-tile | **P**seudo |
| `SUPER + SHIFT + P` | Selector de color (hyprpicker) | **P**icker |
| `SUPER + C` | Centrar ventana | **C**entrar |
| `SUPER + N` | Siguiente ventana | **N**ext |
| `SUPER + G` | Agrupar / desagrupar (pestañas) | **G**roup |
| `SUPER + D` | Alternar split (dwindle) | **D**ividir |
| `SUPER + ENTER` | Abrir/cerrar el cajón (scratchpad) | ENTER = entrar al cajón |
| `SUPER + SHIFT + ENTER` | Meter la ventana en el cajón | variante |

### Espacios de trabajo

| Atajo | Acción |
|---|---|
| `SUPER + 1…9, 0` | Cambiar al espacio 1…10 |
| `SUPER + SHIFT + 1…9, 0` | Mover la ventana al espacio 1…10 |
| `SUPER + rueda del ratón` | Ciclar entre espacios |

### Direcciones — teclado numérico

| Atajo | Acción |
|---|---|
| `SUPER + KP 4 / 8 / 2 / 6` | Mover el foco ← ↑ ↓ → |
| `SUPER + SHIFT + KP 4 / 8 / 2 / 6` | Mover la ventana ← ↑ ↓ → |
| `SUPER + CTRL + KP 4 / 8 / 2 / 6` | Intercambiar ventanas ← ↑ ↓ → |

### Lupa

| Atajo | Acción |
|---|---|
| `SUPER + Z` | Alternar lupa (1× ↔ 1,5×) |
| `SUPER + KP +` | Acercar (+0,5) |
| `SUPER + KP −` | Alejar (−0,5) |

### Capturas de pantalla

| Atajo | Acción |
|---|---|
| `SUPER + S` | Pantalla completa → portapapeles |
| `SUPER + SHIFT + S` | Pantalla completa → archivo |
| `SUPER + CTRL + S` | Región → portapapeles |
| `SUPER + ALT + S` | Región → archivo |
| `SUPER + SHIFT + CTRL + S` | Región → editar con swappy |

### Ratón y teclas de hardware (no son teclas del esquema, se conservan)

| Atajo | Acción |
|`SUPER + clic izquierdo` | Arrastrar ventana |
| `SUPER + clic derecho` | Redimensionar ventana |
| `XF86AudioRaise/Lower/Mute` | Volumen |
| `XF86AudioMicMute` | Silenciar micrófono |
| `XF86MonBrightnessUp/Down` | Brillo |
| `XF86AudioNext/Prev/Play/Pause` | Multimaterial (playerctl) |

---

## Cambios respecto a la configuración anterior

| Antes | Ahora | Motivo |
|---|---|---|
| `SUPER + Q` (terminal) | `SUPER + T` | T = Terminal (mnemotécnico) |
| `SUPER + M` (salir) | `SUPER + SHIFT + Q` | Q = Quit; SHIFT evita accidentes |
| `SUPER + J` (split) | `SUPER + D` | D = Dividir |
| `SUPER + flechas` (foco) | `SUPER + numérico 4/8/2/6` | Sin flechas: el numérico las dibuja |
| `SUPER + minus` (zoom −) | `SUPER + KP −` | Sin símbolos: el − del numérico |
| — | `SUPER + C / N / G / R / SUPRIMIR / ENTER` | Centrar, siguiente, agrupar, recargar, matar, cajón |
| — | `SUPER + CTRL + numérico` | Intercambiar ventanas |
| igual | `E`, `SHIFT + E`, `SPACE`, `X`, `V`, `P`, `SHIFT + P`, `L`, `F`, `S`*, `1…0`, `SHIFT + 1…0`, `Z`, `KP +`, ratón, XF86 | Se conservan |

---

## Notas técnicas

- **NumLock:** los dígitos del numérico se atan con `code:` (keycode XKB) y no
  con keysym, porque con NumLock apagado la misma tecla emite `KP_End` en vez de
  `KP_1`. El keycode nunca cambia → **los atajos funcionan con NumLock en
  cualquier estado**. Los operadores `KP +` / `KP −` no dependen de NumLock, por
  eso se atan por keysym.
- **Teclas de hardware (XF86) y ratón** no forman parte del esquema alfanumérico,
  pero se mantienen: son teclas físicas dedicadas (volumen, brillo, multimedia)
  y no tienen equivalente alfanumérico intuitivo.
- **Comprobar una tecla:** ejecuta `wev` y pulsa la tecla para ver su keysym.
- **La tecla ENTER se escribe `Return`** en el código: es el nombre del keysym
  (`XKB_KEY_Return`); `ENTER`/`Enter` no existen en xkbcommon (ese nombre es
  sólo el del `KP_Enter` del teclado numérico). Igual que `SUPRIMIR` se escribe
  `Delete` y `ESPACIO` se escribe `SPACE`.
- **Recargar:** `SUPER + R` o `hyprctl reload`.
- **Teclas libres para crecer:** letras `A B H I J K M O Q U W Y`, combinaciones
  `SUPER + SHIFT + …` no usadas, y del numérico: `KP 0 1 3 5 7 9`, `KP .`,
  `KP /`, `KP *`, `KP Enter`.

## Archivos

- `modules/bindings.lua` — todos los atajos excepto la lupa.
- `modules/zoom.lua` — lupa (`SUPER + Z`, `SUPER + KP +`, `SUPER + KP −`).
