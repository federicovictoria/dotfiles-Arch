local M = {}

-- ═══════════════════════════════════════════════════════════════════
-- ESQUEMA DE ATAJOS — documentación completa en hypr/KEYBINDS.md
--
-- Solo se usan: letras QWERTY…, números 1234567890, SPACE, ENTER,
-- SUPRIMIR (Delete), teclado numérico y los modificadores
-- SUPER (base) / CTRL / SHIFT / ALT.
--
--   SUPER + letra     → función (la letra suena como la función)
--   SUPER + número    → espacio de trabajo
--   SUPER + SHIFT + … → mover / variante
--   SUPER + numérico  → direcciones (el numérico dibuja las flechas)
-- ═══════════════════════════════════════════════════════════════════

function M.setup(hl, programs)
	local mainMod = "SUPER" -- Tecla Windows como modificador base

	local terminal = programs.terminal
	local fileManager = programs.fileManager
	local menu = programs.menu

	-- ── 1. Lanzadores y sesión ────────────────────────────────────────
	hl.bind(mainMod .. " + T", hl.dsp.exec_cmd(terminal)) -- T = Terminal
	hl.bind(mainMod .. " + E", hl.dsp.exec_cmd(fileManager)) -- E = Explorer (archivos)
	hl.bind(mainMod .. " + SHIFT + E", hl.dsp.exec_cmd("kitty -e yazi")) -- yazi en la terminal
	hl.bind(mainMod .. " + SPACE", hl.dsp.exec_cmd(menu)) -- Espacio = menú de apps
	hl.bind(mainMod .. " + L", hl.dsp.exec_cmd("hyprlock")) -- L = Lock
	hl.bind(mainMod .. " + R", hl.dsp.reload_config()) -- R = Reload
	hl.bind(
		mainMod .. " + SHIFT + Q",
		hl.dsp.exec_cmd("command -v hyprshutdown >/dev/null 2>&1 && hyprshutdown || hyprctl dispatch 'hl.dsp.exit()'")
	) -- Q = Quit (SHIFT por seguridad)

	-- ── 2. Ventanas ───────────────────────────────────────────────────
	hl.bind(mainMod .. " + X", hl.dsp.window.close()) -- X = cerrar
	hl.bind(mainMod .. " + Delete", hl.dsp.window.kill()) -- SUPRIMIR = matar proceso (force)
	hl.bind(mainMod .. " + F", hl.dsp.window.fullscreen()) -- F = Fullscreen
	hl.bind(mainMod .. " + V", hl.dsp.window.float({ action = "toggle" })) -- V = Ventana flotante
	hl.bind(mainMod .. " + P", hl.dsp.window.pseudo()) -- P = Pseudo
	hl.bind(mainMod .. " + SHIFT + P", hl.dsp.exec_cmd("hyprpicker -a")) -- P = Picker (color)
	hl.bind(mainMod .. " + C", hl.dsp.window.center()) -- C = Centrar
	hl.bind(mainMod .. " + N", hl.dsp.window.cycle_next()) -- N = Next (siguiente ventana)
	hl.bind(mainMod .. " + G", hl.dsp.group.toggle()) -- G = Group (agrupar / pestañas)
	hl.bind(mainMod .. " + D", hl.dsp.layout("togglesplit")) -- D = Dividir (dwindle)

	-- ── 3. Cajón (scratchpad) ─────────────────────────────────────────
	-- Nota: el keysym de la tecla ENTER es "Return" (xkbcommon no tiene
	-- "Enter"; ese nombre es sólo el del KP Enter del teclado numérico).
	hl.bind(mainMod .. " + Return", hl.dsp.workspace.toggle_special("magic")) -- ENTER = abrir/cerrar el cajón
	hl.bind(mainMod .. " + SHIFT + Return", hl.dsp.window.move({ workspace = "special:magic" })) -- guardar ventana en el cajón

	-- ── 4. Espacios de trabajo: SUPER + números ───────────────────────
	for i = 1, 10 do
		local key = i % 10 -- la tecla 0 abre el espacio 10
		hl.bind(mainMod .. " + " .. key, hl.dsp.focus({ workspace = i }))
		hl.bind(mainMod .. " + SHIFT + " .. key, hl.dsp.window.move({ workspace = i }))
	end

	-- ── 5. Direcciones: el teclado numérico dibuja las flechas ────────
	-- Se usa code: (keycode XKB) y no keysym porque con NumLock apagado la
	-- misma tecla emite KP_End/KP_Home/… en vez de KP_1/KP_7/…; el keycode
	-- no cambia nunca, así los atajos funcionan con NumLock en cualquier estado.
	local directions = {
		{ code = 83, dir = "left" }, -- KP4 ←
		{ code = 80, dir = "up" }, -- KP8 ↑
		{ code = 88, dir = "down" }, -- KP2 ↓
		{ code = 85, dir = "right" }, -- KP6 →
	}
	for _, d in ipairs(directions) do
		hl.bind(mainMod .. " + code:" .. d.code, hl.dsp.focus({ direction = d.dir })) -- mover el foco
		hl.bind(mainMod .. " + SHIFT + code:" .. d.code, hl.dsp.window.move({ direction = d.dir })) -- mover la ventana
		hl.bind(mainMod .. " + CTRL + code:" .. d.code, hl.dsp.window.swap({ direction = d.dir })) -- intercambiar ventanas
	end

	-- ── 6. Capturas de pantalla: SUPER + S ────────────────────────────
	hl.bind(mainMod .. " + S", hl.dsp.exec_cmd("grim - | wl-copy && notify-send 'Geim' 'Captura guardada' --icon=screenshot"))
	hl.bind(mainMod .. " + SHIFT + S", hl.dsp.exec_cmd("grim ~/Imágenes/$(date +'%Y%m%d_%H%m%S_grim').png && notify-send 'Geim' 'Captura guardada' --icon=screenshot"))
	hl.bind(mainMod .. " + CTRL + S", hl.dsp.exec_cmd("grim -g \"$(slurp)\" - | wl-copy && notify-send 'Geim' 'Captura guardada' --icon=screenshot"))
	hl.bind(mainMod .. " + ALT + S", hl.dsp.exec_cmd("grim -g \"$(slurp)\" ~/Imágenes/$(date +'%Y%m%d_%H%m%S_grim').png && notify-send 'Geim' 'Captura guardada' --icon=screenshot"))
	hl.bind(mainMod .. " + SHIFT + CTRL + S", hl.dsp.exec_cmd("grim -g \"$(slurp)\" - | swappy -f - && notify-send \"Swappy\" \"Captura guardada/editada con éxito\" --icon=screenshot"))

	-- ── 7. Ratón (no son teclas del esquema, se conservan) ────────────
	-- Scroll: ciclar entre espacios
	hl.bind(mainMod .. " + mouse_down", hl.dsp.focus({ workspace = "e+1" }))
	hl.bind(mainMod .. " + mouse_up", hl.dsp.focus({ workspace = "e-1" }))
	-- Arrastrar / redimensionar ventanas
	hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(), { mouse = true })
	hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

	-- ── 8. Teclas de hardware XF86 (volumen, brillo, multimedia) ──────
	hl.bind(
		"XF86AudioRaiseVolume",
		hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+"),
		{ locked = true, repeating = true }
	)
	hl.bind(
		"XF86AudioLowerVolume",
		hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"),
		{ locked = true, repeating = true }
	)
	hl.bind(
		"XF86AudioMute",
		hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"),
		{ locked = true, repeating = true }
	)
	hl.bind(
		"XF86AudioMicMute",
		hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"),
		{ locked = true, repeating = true }
	)
	hl.bind("XF86MonBrightnessUp", hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%+"), { locked = true, repeating = true })
	hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%-"), { locked = true, repeating = true })

	-- Requiere playerctl
	hl.bind("XF86AudioNext", hl.dsp.exec_cmd("playerctl next"), { locked = true })
	hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
	hl.bind("XF86AudioPlay", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
	hl.bind("XF86AudioPrev", hl.dsp.exec_cmd("playerctl previous"), { locked = true })
end

return M
