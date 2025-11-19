local lush = require("lush")
local hsl = require("lush.hsl")
local ops = require("lush_theme.ops")
local generate = require("lush_theme.generate")

---@diagnostic disable: undefined-global
local theme = lush(function(injected_functions)
	local sym = injected_functions.sym

	local palette = {
		bg = hsl(120, 15, 15), -- Dark green
		fg = hsl(120, 100, 90), -- Brightest green
		accent = hsl(140, 50, 50), -- Bright green
	}
	local base = generate.base(palette)

	local syn = {
		string = ops.rotate(base.accent, -30),
		number = ops.rotate(base.text, 20),
		preproc = ops.rotate(base.text, -20),
		hint = ops.lighten(base.muted, 10),
	}

	return {
		-- Normal
		Normal({ fg = base.text, bg = base.bg }),
		NormalNC({ fg = ops.desaturate(base.text, 20), bg = base.bg }),

		Visual({ bg = ops.lighten(base.ghost, 10) }),
		VisualNOS({ bg = ops.lighten(base.ghost, 10) }),

		Conceal({ fg = base.subtle }), -- special case of using bg value in fg

		-- Search
		Search({ fg = base.bg, bg = base.accent }),
		IncSearch({ fg = base.bg, bg = ops.lighten(base.accent, 10), gui = "bold" }),
		CurSearch({ fg = base.bg, bg = ops.lighten(base.accent, 10), gui = "bold" }),
		Substitute({ fg = base.bg, bg = ops.lighten(base.accent, 10) }),

		-- Float
		NormalFloat({ fg = base.text, bg = base.bg_light }),
		FloatBorder({ fg = base.subtle }),
		FloatTitle({ fg = base.header, gui = "bold" }),

		-- Cursors
		Cursor({ gui = "reverse" }),
		lCursor({ gui = "reverse" }),
		CursorIM({ gui = "reverse" }),

		CursorColumn({ bg = base.subtle }),
		CursorLine({ bg = base.subtle }),
		CursorLineFold({ fg = base.muted }),

		TermCursor({ gui = "reverse" }),
		TermCursorNC({ gui = "reverse" }),

		-- Syntax
		Title({ fg = base.header, gui = "bold" }),
		Comment({ fg = base.muted, gui = "italic" }),
		Whitespace({ fg = base.muted }),
		SpecialKey({ fg = base.muted }),
		NonText({ fg = base.muted }),
		EndOfBuffer({ fg = base.ghost }),

		-- Gutter
		LineNr({ fg = base.muted }),
		LineNrAbove({ fg = base.muted }),
		LineNrBelow({ fg = base.muted }),

		CursorLineSign({ fg = base.muted }),
		CursorLineNr({ fg = base.header, gui = "bold" }),

		-- Status
		StatusLine({ fg = base.text, bg = base.bg_lighter, gui = "bold" }),
		StatusLineNC({ fg = base.muted, bg = base.bg_light }),

		-- Tablines
		TabLine({ fg = base.muted, bg = base.bg_light }),
		TabLineFill({ bg = base.bg }),
		TabLineSel({ fg = base.header, bg = base.bg, gui = "bold" }),

		-- Windows
		VertSplit({ fg = base.subtle }),
		WinSeparator({ fg = base.subtle }),
		WinBar({ fg = base.text, gui = "bold" }),
		WinBarNC({ fg = base.muted }),

		-- Popup menu
		Pmenu({ fg = base.text, bg = base.bg_light }),
		PmenuSel({ fg = base.header, bg = base.bg_lighter, gui = "bold" }),
		PmenuKind({ fg = base.emphasis, bg = base.bg_light }),
		PmenuKindSel({ fg = base.emphasis, bg = base.bg_lighter, gui = "bold" }),
		PmenuExtra({ fg = base.muted, bg = base.bg_light }),
		PmenuExtraSel({ fg = base.text, bg = base.bg_lighter }),
		PmenuSbar({ bg = base.subtle }),
		PmenuThumb({ bg = base.ghost }),

		-- SYNTAX
		String({ fg = syn.string }),
		Character({ fg = syn.string }),

		Identifier({ fg = base.text }),
		Type({ fg = ops.darken(base.text, 20) }),
		StorageClass({ fg = ops.darken(base.text, 20) }),
		Structure({ fg = ops.darken(base.text, 20) }),
		Typedef({ fg = ops.darken(base.text, 20), bg = base.ghost }),

		Number({ fg = syn.number }),
		Boolean({ fg = syn.number }),
		Float({ fg = syn.number }),
		Constant({ fg = base.text }),

		Statement({ fg = base.text, bg = base.ghost }),
		Conditional({ fg = base.text, bg = base.ghost }),
		Repeat({ fg = base.text, bg = base.ghost }),
		Label({ fg = base.text, bg = base.ghost }),
		Keyword({ fg = base.emphasis }),
		Exception({ fg = base.text, bg = base.ghost }),
		Operator({ fg = base.muted }),

		Function({ fg = base.text, bg = base.ghost }),

		PreProc({ fg = syn.preproc }),
		Include({ fg = syn.preproc }),
		Define({ fg = syn.preproc }),
		Macro({ fg = syn.preproc }),
		PreCondit({ fg = syn.preproc }),

		Special({ fg = ops.lighten(base.text, 10) }),
		SpecialChar({ fg = ops.lighten(base.text, 10) }),
		Tag({ fg = base.emphasis }),
		Delimiter({ fg = ops.lighten(base.muted, 5) }),
		SpecialComment({ fg = ops.lighten(base.muted, 15), gui = "italic" }),
		Debug({ fg = base.error_red }),

		Underlined({ fg = base.info_blue, gui = "underline" }),
		Ignore({ fg = base.ghost }),
		Todo({ fg = base.accent, gui = "bold,italic" }),

		-- Treesitter equivalents
		sym("@variable")({ Text }),
		sym("@text.title")({ Title }),
	}
end)

return theme
