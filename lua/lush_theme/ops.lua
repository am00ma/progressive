-- Invert operations for light and dark
--  - lighten
--  - darken
--  - saturate
--  - desaturate
--  - rotate
-- Dark is considered default, so `lighten` will increase emphasis.
-- TODO: Do `saturate`, `desaturate`, `rotate` ops need inversion?
if vim.o.background == "dark" then
	return {
		lighten = function(color, val)
			return color.lighten(val)
		end,
		darken = function(color, val)
			return color.darken(val)
		end,
		saturate = function(color, val)
			return color.saturate(val)
		end,
		desaturate = function(color, val)
			return color.desaturate(val)
		end,
		rotate = function(color, val)
			return color.rotate(val)
		end,
	}
else
	return {
		lighten = function(color, val)
			return color.darken(val)
		end,
		darken = function(color, val)
			return color.lighten(val)
		end,
		saturate = function(color, val)
			return color.desaturate(val)
		end,
		desaturate = function(color, val)
			return color.saturate(val)
		end,
		rotate = function(color, val)
			return color.rotate(-val)
		end,
	}
end
