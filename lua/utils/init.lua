-- ~/.config/nvim/lua/utils/init.lua
local utils = {}

-- Re-export submodules so callers can do: require("utils").color_overrides.vague_line_colors()
utils.color_overrides = require("utils.color_overrides")
utils.dashboard = require("utils.dashboard")

--- Expand paths like "~/notes/foo.md" → "/home/you/notes/foo.md"
function utils.expand_path(path)
	if path:sub(1, 1) == "~" then
		return (os.getenv("HOME") or "") .. path:sub(2)
	end
	return path
end

--- Useful for centering floating windows
function utils.center_in(outer, inner)
	return math.floor((outer - inner) / 2)
end

return utils
