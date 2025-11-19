local ops = require("themes.lightdarkops")

local M = {}

-- stylua: ignore start
M.diag = function(palette)
	return {
		error   = palette.fg,
		warning = palette.fg,
		info    = palette.fg,
		success = palette.fg,
	}
end

M.base = function(palette)

    local diag = M.diag(palette)

	return {

		-- Normal
		bg         = palette.bg,
		text       = palette.fg,
		accent     = palette.accent,

		-- Extra emphasis with bg
		bg_light   = ops.darken(palette.bg, 10),
		bg_lighter = ops.darken(palette.bg, 20),

		-- Extra emphasis with fg
		header     = ops.saturate(palette.accent, 20),
		emphasis   = ops.saturate(palette.accent, 10),

		-- Decrease emphasis with fg
		muted      = ops.darken(palette.fg, 5),

		-- Decrease emphasis with bg
		ghost      = ops.darken(palette.bg, 10),
		subtle     = ops.darken(palette.bg, 20),

		-- Diagnostics
		error      = diag.error,
		warning    = diag.warning,
		info       = diag.info,
		success    = diag.success,

	}
end
-- stylua: ignore stop

return M
