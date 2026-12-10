local M = {}

function M.setup(hl)
	hl.on("hyprland.start", function()
		hl.exec_cmd("nm-applet")
		hl.exec_cmd("waybar")
		hl.exec_cmd("hypridle")
		hl.exec_cmd("hyprpaper")
	end)
end

return M
