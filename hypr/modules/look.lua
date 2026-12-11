local M = {}

function M.setup(hl)
	-- Refer to https://wiki.hypr.land/Configuring/Basics/Variables/
	hl.config({
		general = {
			gaps_in = 2,
			gaps_out = 2,

			border_size = 0,

			col = {
				active_border = { colors = { "rgba(33ccffee)", "rgba(00ff99ee)" }, angle = 45 },
				inactive_border = "rgba(595959aa)",
			},

			-- Set to true to enable resizing windows by clicking and dragging on borders and gaps
			resize_on_border = true,

			-- Please see https://wiki.hypr.land/Configuring/Advanced-and-Cool/Tearing/ before you turn this on
			allow_tearing = false,
			layout = "dwindle",
		},

		decoration = {
			rounding = 5,
			rounding_power = 2,

			-- Change transparency of focused and unfocused windows
			active_opacity = 1.0,
			inactive_opacity = 0.8,

			shadow = {
				enabled = true,
				range = 5,
				render_power = 2,
				color = 0xee1a1a1a,
			},

			blur = {
				enabled = true,
				size = 3,
				passes = 2,
				vibrancy = 0.1696,
			},
		},

		animations = {
			enabled = true,
		},
	})

	-- ═══════════════════════════════════════════════════════════════
	-- ANIMATION CURVES — Fluid & Bounce-Free
	-- Philosophy: critically damped springs (ζ ≈ 1 → no overshoot)
	-- and overshoot-free beziers (Y ≤ 1) for pure, elegant motion.
	-- ═══════════════════════════════════════════════════════════════

	-- Bezier curves — all control points within [0,1] so nothing bounces
	hl.curve("satinOut", { type = "bezier", points = { { 0.165, 0.84 }, { 0.44, 1 } } })   -- easeOutQuart: confident settle
	hl.curve("gentleFade", { type = "bezier", points = { { 0.39, 0.575 }, { 0.565, 1 } } }) -- easeOutSine: natural appear
	hl.curve("calmInOut", { type = "bezier", points = { { 0.45, 0.05 }, { 0.55, 0.95 } } })  -- easeInOutSine: symmetric, quiet
	hl.curve("graceInOut", { type = "bezier", points = { { 0.77, 0 }, { 0.175, 1 } } })      -- easeInOutQuart: graceful exit

	-- Spring curves — critically damped: damping = 2·√(stiffness·mass)
	-- ζ ≈ 1.0 → settles fast with ZERO bounce (see doc: overdamped/critical)
	hl.curve("buttery", { type = "spring", mass = 1, stiffness = 170, damping = 26 }) -- ζ ≈ 1.00
	hl.curve("silk",    { type = "spring", mass = 1, stiffness = 140, damping = 24 }) -- ζ ≈ 1.01
	hl.curve("crisp",   { type = "spring", mass = 1, stiffness = 200, damping = 29 }) -- ζ ≈ 1.03
	hl.curve("calm",    { type = "spring", mass = 1, stiffness = 110, damping = 21 }) -- ζ ≈ 1.00
	hl.curve("airy",    { type = "spring", mass = 1, stiffness = 90,  damping = 19 }) -- ζ ≈ 1.00

	-- ═══════════════════════════════════════════════════════════════
	-- GLOBAL ANIMATION SETTINGS
	-- ═══════════════════════════════════════════════════════════════
	hl.animation({ leaf = "global", enabled = true, speed = 8, bezier = "satinOut" })

	-- ═══════════════════════════════════════════════════════════════
	-- WINDOW ANIMATIONS — Core feel
	-- Opens settle in softly, exits are quick but graceful
	-- ═══════════════════════════════════════════════════════════════
	hl.animation({ leaf = "windows", enabled = true, speed = 6, spring = "buttery" })
	hl.animation({ leaf = "windowsIn", enabled = true, speed = 6, spring = "silk", style = "popin 85%" })
	hl.animation({ leaf = "windowsOut", enabled = true, speed = 5, bezier = "graceInOut", style = "popin 85%" })
	hl.animation({ leaf = "windowsMove", enabled = true, speed = 4, spring = "airy" })

	-- ═══════════════════════════════════════════════════════════════
	-- LAYER ANIMATIONS — Popups, menus, OSD
	-- ═══════════════════════════════════════════════════════════════
	hl.animation({ leaf = "layers", enabled = true, speed = 5, spring = "buttery" })
	hl.animation({ leaf = "layersIn", enabled = true, speed = 5, spring = "silk", style = "fade" })
	hl.animation({ leaf = "layersOut", enabled = true, speed = 4, bezier = "graceInOut", style = "fade" })

	-- ═══════════════════════════════════════════════════════════════
	-- FADE ANIMATIONS — Sine easing for the most natural opacity feel
	-- ═══════════════════════════════════════════════════════════════
	hl.animation({ leaf = "fade", enabled = true, speed = 6, bezier = "calmInOut" })
	hl.animation({ leaf = "fadeIn", enabled = true, speed = 6, bezier = "gentleFade" })
	hl.animation({ leaf = "fadeOut", enabled = true, speed = 5, bezier = "graceInOut" })
	hl.animation({ leaf = "fadeSwitch", enabled = true, speed = 7, spring = "calm" })
	hl.animation({ leaf = "fadeShadow", enabled = true, speed = 8, bezier = "gentleFade" })
	hl.animation({ leaf = "fadeGlow", enabled = true, speed = 8, bezier = "gentleFade" })
	hl.animation({ leaf = "fadeDim", enabled = true, speed = 10, spring = "calm" })
	hl.animation({ leaf = "fadeLayers", enabled = true, speed = 5, bezier = "calmInOut" })
	hl.animation({ leaf = "fadeLayersIn", enabled = true, speed = 5, bezier = "gentleFade" })
	hl.animation({ leaf = "fadeLayersOut", enabled = true, speed = 4, bezier = "graceInOut" })
	hl.animation({ leaf = "fadePopups", enabled = true, speed = 4, bezier = "calmInOut" })
	hl.animation({ leaf = "fadePopupsIn", enabled = true, speed = 4, bezier = "gentleFade" })
	hl.animation({ leaf = "fadePopupsOut", enabled = true, speed = 3, bezier = "graceInOut" })
	hl.animation({ leaf = "fadeDpms", enabled = true, speed = 15, bezier = "calmInOut" })

	-- ═══════════════════════════════════════════════════════════════
	-- BORDER & DECORATION ANIMATIONS
	-- NOTE: style = "loop" forces rendering at your monitor's refresh
	-- rate constantly (even idle) — see doc warning. Only enable for
	-- decorations that are actually visible on screen.
	-- ═══════════════════════════════════════════════════════════════
	hl.animation({ leaf = "border", enabled = true, speed = 8, bezier = "calmInOut" })
	-- border_size = 0 → border invisible, loop would waste GPU/battery
	hl.animation({ leaf = "borderangle", enabled = false })
	-- shadow color is solid → gradient angle has no visible effect
	hl.animation({ leaf = "shadowangle", enabled = false })
	-- glow not configured in decoration → loop would waste GPU/battery
	hl.animation({ leaf = "glowangle", enabled = false })

	-- ═══════════════════════════════════════════════════════════════
	-- WORKSPACE ANIMATIONS — Fluid switch, zero overshoot
	-- ═══════════════════════════════════════════════════════════════
	hl.animation({ leaf = "workspaces", enabled = true, speed = 7, spring = "buttery", style = "slidefade 15%" })
	hl.animation({ leaf = "workspacesIn", enabled = true, speed = 7, spring = "crisp", style = "slidefade 15%" })
	hl.animation({ leaf = "workspacesOut", enabled = true, speed = 6, bezier = "graceInOut", style = "slidefade 15%" })
	hl.animation({ leaf = "specialWorkspace", enabled = true, speed = 6, spring = "buttery", style = "slidefade 20%" })
	hl.animation({ leaf = "specialWorkspaceIn", enabled = true, speed = 6, spring = "crisp", style = "slidefade 20%" })
	hl.animation({ leaf = "specialWorkspaceOut", enabled = true, speed = 5, bezier = "graceInOut", style = "slidefade 20%" })

	-- ═══════════════════════════════════════════════════════════════
	-- ZOOM & MONITOR ANIMATIONS
	-- ═══════════════════════════════════════════════════════════════
	hl.animation({ leaf = "zoomFactor", enabled = true, speed = 6, bezier = "satinOut" })
	hl.animation({ leaf = "monitorAdded", enabled = true, speed = 8, spring = "silk" })

	-- See https://wiki.hypr.land/Configuring/Layouts/Dwindle-Layout/ for more
	hl.config({
		dwindle = {
			preserve_split = true, -- You probably want this
		},
	})

	-- See https://wiki.hypr.land/Configuring/Layouts/Master-Layout/ for more
	hl.config({
		master = {
			new_status = "master",
		},
	})

	-- See https://wiki.hypr.land/Configuring/Layouts/Scrolling-Layout/ for more
	hl.config({
		scrolling = {
			fullscreen_on_one_column = true,
		},
	})

	hl.config({
		misc = {
			force_default_wallpaper = -1, -- Set to 0 or 1 to disable the anime mascot wallpapers
			disable_hyprland_logo = false, -- If true disables the random hyprland logo / anime girl background. :(
		},
	})
end

return M
