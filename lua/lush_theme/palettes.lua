local hsl = require("lush.hsl")

return {
	bluish = { bg = hsl(220, 25, 85), fg = hsl(220, 5, 5), accent = hsl(240, 25, 35) },
	beige = { bg = hsl(40, 25, 80), fg = hsl(100, 15, 15), accent = hsl(20, 35, 35) },
	pink = { bg = hsl(0, 35, 90), fg = hsl(180, 5, 5), accent = hsl(20, 35, 35) },

	green = {
		bg = hsl(100, 15, 0),
		fg = hsl(100, 25, 5),
		accent = hsl(0, 40, 25),
	},

	combo_red_blue = { bg = hsl(220, 25, 85), fg = hsl(20, 65, 45), accent = hsl(0, 40, 25) },
	combo_blue_red = { bg = hsl(20, 65, 45), fg = hsl(220, 25, 85), accent = hsl(0, 40, 10) },
	combo_black_white = { bg = hsl(220, 15, 100), fg = hsl(220, 5, 5), accent = hsl(240, 25, 35) },
}
