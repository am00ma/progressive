local lush = require("lush")
local hsl = require("lush.hsl")

local utils = {}

utils.dark = {
	ops = {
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
	},

	diag = {
		error_red = hsl(355, 70, 60),
		warning_orange = hsl(35, 80, 58),
		info_blue = hsl(210, 70, 62),
		success_green = hsl(150, 55, 55),
	},
}

utils.light = {
	ops = {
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
	},

	diag = {
		error_red = hsl(355, 70, 60),
		warning_orange = hsl(35, 80, 58),
		info_blue = hsl(210, 70, 62),
		success_green = hsl(150, 55, 55),
	},
}

local gen = {}

-- Generate syntax colors from base
gen.gen_syntax_colors = function(base, ops)
	return {
		string = ops.rotate(base.accent, -30),
		number = ops.rotate(base.text, 20),
		preproc = ops.rotate(base.text, -20),
		hint = ops.lighten(base.muted, 10),
	}
end

-- Generate diagnostic color sets
gen.gen_diag_set = function(color, ops)
	return {
		fg = color,
		virtual = ops.darken(color, 20),
		bg = ops.darken(color, 60),
		bg_subtle = ops.darken(color, 70),
	}
end

gen.gen_base = function(palette)
	local ops = {}
	local diag = {}

	if vim.o.background == "light" then
		ops = utils.light.ops
		diag = utils.light.diag
	else
		ops = utils.dark.ops
		diag = utils.dark.diag

		local temp = palette.fg
		palette.fg = palette.bg
		palette.bg = temp
		palette.accent = palette.fg.saturate(20) -- intentional not using ops
	end

	return {
		bg = palette.bg,
		bg_light = ops.lighten(palette.bg, 10),
		bg_lighter = ops.lighten(palette.bg, 20),

		header = ops.saturate(palette.accent, 20),
		emphasis = ops.saturate(palette.accent, 10),
		accent = palette.accent,
		text = palette.fg,
		muted = ops.lighten(palette.fg, 5),
		ghost = ops.lighten(palette.bg, 10),
		subtle = ops.lighten(palette.bg, 20),

		error_red = diag.error_red,
		warning_orange = diag.warning_orange,
		info_blue = diag.info_blue,
		success_green = diag.success_green,

		ops = ops,
	}
end

local palettes = {
	bluish = { bg = hsl(220, 25, 85), fg = hsl(220, 5, 5), accent = hsl(240, 25, 35) },
	beige = { bg = hsl(40, 25, 80), fg = hsl(100, 15, 15), accent = hsl(20, 35, 35) },
	pink = { bg = hsl(0, 35, 90), fg = hsl(180, 5, 5), accent = hsl(20, 35, 35) },
	green = { bg = hsl(100, 25, 100), fg = hsl(100, 25, 5), accent = hsl(0, 40, 25) },
	combo_red_blue = { bg = hsl(220, 25, 85), fg = hsl(20, 65, 45), accent = hsl(0, 40, 25) },
	combo_blue_red = { bg = hsl(20, 65, 45), fg = hsl(220, 25, 85), accent = hsl(0, 40, 10) },
	combo_black_white = { bg = hsl(220, 15, 100), fg = hsl(220, 5, 5), accent = hsl(240, 25, 35) },
}

---@diagnostic disable: undefined-global
local theme = lush(function(injected_functions)
	local sym = injected_functions.sym

	local palette = palettes.green
	local base = gen.gen_base(palette)

	local ops = base.ops
	local syn = gen.gen_syntax_colors(base, ops)

	-- Diagnostic sets
	local d_error = gen.gen_diag_set(base.error_red, ops)
	local d_warn = gen.gen_diag_set(base.warning_orange, ops)
	local d_info = gen.gen_diag_set(base.info_blue, ops)
	local d_ok = gen.gen_diag_set(base.success_green, ops)
	local d_hint = gen.gen_diag_set(syn.hint, ops)

	return {
		-- UI ELEMENTS
		Title({ fg = base.header, gui = "bold" }),
		CursorLineNr({ fg = base.header, gui = "bold" }),
		MatchParen({ fg = base.header, bg = base.ghost, gui = "bold" }),
		TabLineSel({ fg = base.header, bg = base.bg, gui = "bold" }),
		FloatTitle({ fg = base.header, gui = "bold" }),

		Normal({ fg = base.text, bg = base.bg }),
		NormalFloat({ fg = base.text, bg = base.bg_light }),
		NormalNC({ fg = ops.darken(base.text, 5), bg = base.bg }),

		Comment({ fg = base.muted, gui = "italic" }),
		LineNr({ fg = base.muted }),
		LineNrAbove({ fg = base.muted }),
		LineNrBelow({ fg = base.muted }),
		NonText({ fg = base.muted }),
		SpecialKey({ fg = base.muted }),
		Whitespace({ fg = base.muted }),
		EndOfBuffer({ fg = base.ghost }),

		VertSplit({ fg = base.subtle }),
		WinSeparator({ fg = base.subtle }),
		SignColumn({ bg = base.bg }),
		FoldColumn({ fg = base.muted, bg = base.bg }),
		FloatBorder({ fg = base.subtle }),

		CursorLine({ bg = base.ghost }),
		CursorColumn({ bg = base.ghost }),
		ColorColumn({ bg = base.ghost }),
		Folded({ fg = base.muted, bg = base.ghost }),

		Search({ fg = base.bg, bg = base.accent }),
		IncSearch({ fg = base.bg, bg = ops.lighten(base.accent, 10), gui = "bold" }),
		CurSearch({ fg = base.bg, bg = ops.lighten(base.accent, 10), gui = "bold" }),
		Substitute({ fg = base.bg, bg = ops.lighten(base.accent, 10) }),
		Visual({ bg = ops.lighten(base.ghost, 10) }),
		VisualNOS({ bg = ops.lighten(base.ghost, 10) }),

		StatusLine({ fg = base.text, bg = base.bg_lighter, gui = "bold" }),
		StatusLineNC({ fg = base.muted, bg = base.bg_light }),
		TabLine({ fg = base.muted, bg = base.bg_light }),
		TabLineFill({ bg = base.bg }),
		WildMenu({ fg = base.header, bg = base.bg_lighter, gui = "bold" }),

		Pmenu({ fg = base.text, bg = base.bg_light }),
		PmenuSel({ fg = base.header, bg = base.bg_lighter, gui = "bold" }),
		PmenuKind({ fg = base.emphasis, bg = base.bg_light }),
		PmenuKindSel({ fg = base.emphasis, bg = base.bg_lighter, gui = "bold" }),
		PmenuExtra({ fg = base.muted, bg = base.bg_light }),
		PmenuExtraSel({ fg = base.text, bg = base.bg_lighter }),
		PmenuSbar({ bg = base.subtle }),
		PmenuThumb({ bg = base.muted }),

		Question({ fg = base.success_green }),
		MoreMsg({ fg = base.success_green }),
		ModeMsg({ fg = base.muted }),
		MsgArea({ fg = base.text }),
		MsgSeparator({ fg = base.subtle }),
		QuickFixLine({ bg = ops.darken(base.accent, 40) }),

		WinBar({ fg = base.text, gui = "bold" }),
		WinBarNC({ fg = base.muted }),

		TermCursor({ gui = "reverse" }),
		TermCursorNC({ gui = "reverse" }),
		Cursor({ gui = "reverse" }),
		lCursor({ gui = "reverse" }),
		CursorIM({ gui = "reverse" }),
		CursorLineFold({ fg = base.muted }),
		CursorLineSign({ fg = base.muted }),

		Conceal({ fg = base.subtle }),
		Directory({ fg = base.emphasis }),

		-- Diffs
		DiffAdd({ bg = d_ok.bg }),
		DiffChange({ bg = d_info.bg }),
		DiffDelete({ fg = ops.darken(base.error_red, 30), bg = d_error.bg_subtle }),
		DiffText({ bg = ops.darken(base.info_blue, 50), gui = "bold" }),

		-- DIAGNOSTICS
		Error({ fg = base.error_red, gui = "bold" }),
		ErrorMsg({ fg = base.error_red, gui = "bold" }),
		DiagnosticError({ fg = d_error.fg }),
		DiagnosticVirtualTextError({ fg = d_error.virtual }),
		DiagnosticUnderlineError({ sp = d_error.fg, gui = "undercurl" }),
		DiagnosticFloatingError({ fg = d_error.fg }),
		DiagnosticSignError({ fg = d_error.fg }),

		WarningMsg({ fg = base.warning_orange }),
		DiagnosticWarn({ fg = d_warn.fg }),
		DiagnosticVirtualTextWarn({ fg = d_warn.virtual }),
		DiagnosticUnderlineWarn({ sp = d_warn.fg, gui = "undercurl" }),
		DiagnosticFloatingWarn({ fg = d_warn.fg }),
		DiagnosticSignWarn({ fg = d_warn.fg }),

		DiagnosticInfo({ fg = d_info.fg }),
		DiagnosticVirtualTextInfo({ fg = d_info.virtual }),
		DiagnosticUnderlineInfo({ sp = d_info.fg, gui = "undercurl" }),
		DiagnosticFloatingInfo({ fg = d_info.fg }),
		DiagnosticSignInfo({ fg = d_info.fg }),

		DiagnosticHint({ fg = d_hint.fg }),
		DiagnosticVirtualTextHint({ fg = d_hint.virtual }),
		DiagnosticUnderlineHint({ sp = d_hint.fg, gui = "undercurl" }),
		DiagnosticFloatingHint({ fg = d_hint.fg }),
		DiagnosticSignHint({ fg = d_hint.fg }),

		DiagnosticOk({ fg = d_ok.fg }),
		DiagnosticVirtualTextOk({ fg = d_ok.virtual }),
		DiagnosticUnderlineOk({ sp = d_ok.fg, gui = "undercurl" }),
		DiagnosticFloatingOk({ fg = d_ok.fg }),
		DiagnosticSignOk({ fg = d_ok.fg }),

		SpellBad({ sp = base.error_red, gui = "undercurl" }),
		SpellCap({ sp = base.warning_orange, gui = "undercurl" }),
		SpellLocal({ sp = syn.hint, gui = "undercurl" }),
		SpellRare({ sp = syn.hint, gui = "undercurl" }),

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

		-- LSP
		LspReferenceText({ bg = ops.lighten(base.ghost, 5) }),
		LspReferenceRead({ bg = ops.lighten(base.ghost, 5) }),
		LspReferenceWrite({ bg = ops.lighten(base.ghost, 8) }),
		LspCodeLens({ fg = base.muted, gui = "italic" }),
		LspCodeLensSeparator({ fg = base.subtle }),
		LspSignatureActiveParameter({ fg = base.accent, gui = "bold" }),

		-- TREE-SITTER
		sym("@text.literal")({ String }),
		sym("@text.reference")({ Identifier }),
		sym("@text.title")({ Title }),
		sym("@text.uri")({ Underlined }),
		sym("@text.underline")({ Underlined }),
		sym("@text.todo")({ Todo }),

		sym("@comment")({ Comment }),
		sym("@comment.documentation")({ SpecialComment }),

		sym("@punctuation")({ Delimiter }),
		sym("@punctuation.delimiter")({ Delimiter }),
		sym("@punctuation.bracket")({ Delimiter }),
		sym("@punctuation.special")({ Special }),

		sym("@constant")({ Constant }),
		sym("@constant.builtin")({ Number }),
		sym("@constant.macro")({ Define }),

		sym("@string")({ String }),
		sym("@string.escape")({ SpecialChar }),
		sym("@string.special")({ SpecialChar }),
		sym("@string.regex")({ SpecialChar }),
		sym("@character")({ Character }),
		sym("@character.special")({ SpecialChar }),

		sym("@number")({ Number }),
		sym("@boolean")({ Boolean }),
		sym("@float")({ Float }),

		sym("@function")({ Function }),
		sym("@function.builtin")({ Function }),
		sym("@function.macro")({ Macro }),
		sym("@function.call")({ Function }),
		sym("@method")({ Function }),
		sym("@method.call")({ Function }),

		sym("@parameter")({ Identifier }),
		sym("@variable")({ Identifier }),
		sym("@variable.builtin")({ Identifier }),
		sym("@variable.parameter")({ Identifier }),
		sym("@variable.member")({ Identifier }),

		sym("@field")({ Identifier }),
		sym("@property")({ Identifier }),

		sym("@constructor")({ Special }),

		sym("@keyword")({ Keyword }),
		sym("@keyword.function")({ Keyword }),
		sym("@keyword.operator")({ Operator }),
		sym("@keyword.return")({ Keyword }),
		sym("@conditional")({ Conditional }),
		sym("@repeat")({ Repeat }),
		sym("@label")({ Label }),
		sym("@operator")({ Operator }),
		sym("@exception")({ Exception }),

		sym("@type")({ Type }),
		sym("@type.builtin")({ Type }),
		sym("@type.definition")({ Typedef }),
		sym("@type.qualifier")({ Keyword }),

		sym("@storageclass")({ StorageClass }),
		sym("@structure")({ Structure }),
		sym("@namespace")({ Identifier }),

		sym("@include")({ Include }),
		sym("@preproc")({ PreProc }),
		sym("@define")({ Define }),
		sym("@macro")({ Macro }),

		sym("@tag")({ Tag }),
		sym("@tag.attribute")({ Identifier }),
		sym("@tag.delimiter")({ Delimiter }),

		sym("@debug")({ Debug }),

		sym("@markup.strong")({ gui = "bold" }),
		sym("@markup.italic")({ gui = "italic" }),
		sym("@markup.underline")({ gui = "underline" }),
		sym("@markup.strike")({ gui = "strikethrough" }),
		sym("@markup.heading")({ Title }),
		sym("@markup.link")({ String }),
		sym("@markup.link.url")({ Underlined }),
		sym("@markup.link.label")({ String }),
		sym("@markup.raw")({ String }),
		sym("@markup.list")({ String }),
		sym("@markup.quote")({ Comment }),

		sym("@attribute")({ PreProc }),
		sym("@module")({ Identifier }),
	}
end)

return theme

-- vi:nowrap
