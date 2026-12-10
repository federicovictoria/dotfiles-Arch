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

	hl.curve("easeOutQuint", { type = "bezier", points = { { 0.23, 1 }, { 0.32, 1 } } })
	hl.curve("easeInOutCubic", { type = "bezier", points = { { 0.65, 0.05 }, { 0.36, 1 } } })
	hl.curve("linear", { type = "bezier", points = { { 0, 0 }, { 1, 1 } } })
	hl.curve("almostLinear", { type = "bezier", points = { { 0.5, 0.5 }, { 0.75, 1 } } })
	hl.curve("quick", { type = "bezier", points = { { 0.15, 0 }, { 0.1, 1 } } })

	hl.curve("techSpring", { type = "bezier", points = { { 0.175, 0.885 }, { 0.32, 1.275 } } })

	hl.animation({ leaf = "global", enabled = true, speed = 10, bezier = "default" })

	hl.animation({ leaf = "border", enabled = true, speed = 6, bezier = "easeOutQuint" })
	hl.animation({ leaf = "windows", enabled = true, speed = 5, bezier = "easeOutQuint" })
	hl.animation({ leaf = "windowsIn", enabled = true, speed = 5, bezier = "techSpring", style = "popin 80%" })
	hl.animation({ leaf = "windowsOut", enabled = true, speed = 4, bezier = "easeInOutCubic", style = "popin 80%" })
	hl.animation({ leaf = "fadeIn", enabled = true, speed = 5, bezier = "almostLinear" })
	hl.animation({ leaf = "fadeOut", enabled = true, speed = 5, bezier = "almostLinear" })
	hl.animation({ leaf = "fade", enabled = true, speed = 5, bezier = "quick" })
	hl.animation({ leaf = "layers", enabled = true, speed = 5, bezier = "easeOutQuint" })
	hl.animation({ leaf = "layersIn", enabled = true, speed = 5, bezier = "easeOutQuint", style = "fade" })
	hl.animation({ leaf = "layersOut", enabled = true, speed = 3, bezier = "linear", style = "fade" })
	hl.animation({ leaf = "fadeLayersIn", enabled = true, speed = 5, bezier = "almostLinear" })
	hl.animation({ leaf = "fadeLayersOut", enabled = true, speed = 5, bezier = "almostLinear" })
	hl.animation({ leaf = "workspaces", enabled = true, speed = 4, bezier = "easeInOutCubic", style = "slide" })
	hl.animation({ leaf = "workspacesIn", enabled = true, speed = 4, bezier = "easeInOutCubic", style = "slide" })
	hl.animation({ leaf = "workspacesOut", enabled = true, speed = 4, bezier = "easeInOutCubic", style = "slide" })
	hl.animation({ leaf = "zoomFactor", enabled = true, speed = 7, bezier = "quick" })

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
