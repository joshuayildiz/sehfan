local sehfan = require("sehfan.colors")

local theme = {}

theme.loadSyntax = function()
	-- Syntax highlight groups
	local syntax = {
		Type = { fg = sehfan.sehfan9_gui }, -- int, long, char, etc.
		StorageClass = { fg = sehfan.sehfan9_gui }, -- static, register, volatile, etc.
		Structure = { fg = sehfan.sehfan9_gui }, -- struct, union, enum, etc.
		Constant = { fg = sehfan.sehfan4_gui }, -- any constant
		String = { fg = sehfan.sehfan14_gui, bg = sehfan.none, style = "italic" }, -- Any string
		Character = { fg = sehfan.sehfan14_gui }, -- any character constant: 'c', '\n'
		Number = { fg = sehfan.sehfan15_gui }, -- a number constant: 5
		Boolean = { fg = sehfan.sehfan9_gui }, -- a boolean constant: TRUE, false
		Float = { fg = sehfan.sehfan15_gui }, -- a floating point constant: 2.3e10
		Statement = { fg = sehfan.sehfan9_gui }, -- any statement
		Label = { fg = sehfan.sehfan9_gui }, -- case, default, etc.
		Operator = { fg = sehfan.sehfan9_gui }, -- sizeof", "+", "*", etc.
		Exception = { fg = sehfan.sehfan9_gui }, -- try, catch, throw
		PreProc = { fg = sehfan.sehfan9_gui }, -- generic Preprocessor
		Include = { fg = sehfan.sehfan9_gui }, -- preprocessor #include
		Define = { fg = sehfan.sehfan9_gui }, -- preprocessor #define
		Macro = { fg = sehfan.sehfan9_gui }, -- same as Define
		Typedef = { fg = sehfan.sehfan9_gui }, -- A typedef
		PreCondit = { fg = sehfan.sehfan13_gui }, -- preprocessor #if, #else, #endif, etc.
		Special = { fg = sehfan.sehfan4_gui }, -- any special symbol
		SpecialChar = { fg = sehfan.sehfan13_gui }, -- special character in a constant
		Tag = { fg = sehfan.sehfan4_gui }, -- you can use CTRL-] on this
		Delimiter = { fg = sehfan.sehfan6_gui }, -- character that needs attention like , or .
		SpecialComment = { fg = sehfan.sehfan8_gui }, -- special things inside a comment
		Debug = { fg = sehfan.sehfan11_gui }, -- debugging statements
		Underlined = { fg = sehfan.link, bg = sehfan.none, style = "underline" }, -- text that stands out, HTML links
		Ignore = { fg = sehfan.disabled }, -- left blank, hidden
		Error = { fg = sehfan.error, bg = sehfan.none, style = "bold,underline" }, -- any erroneous construct
		Todo = { fg = sehfan.sehfan13_gui, bg = sehfan.none, style = "bold,italic" }, -- anything that needs extra attention; mostly the keywords TODO FIXME and XXX
		Conceal = { fg = sehfan.none, bg = sehfan.bg },

		htmlLink = { fg = sehfan.link, style = "underline" },
		htmlH1 = { fg = sehfan.sehfan8_gui, style = "bold" },
		htmlH2 = { fg = sehfan.sehfan11_gui, style = "bold" },
		htmlH3 = { fg = sehfan.sehfan14_gui, style = "bold" },
		htmlH4 = { fg = sehfan.sehfan15_gui, style = "bold" },
		htmlH5 = { fg = sehfan.sehfan9_gui, style = "bold" },
		markdownH1 = { fg = sehfan.sehfan8_gui, style = "bold" },
		markdownH2 = { fg = sehfan.sehfan11_gui, style = "bold" },
		markdownH3 = { fg = sehfan.sehfan14_gui, style = "bold" },
		markdownH1Delimiter = { fg = sehfan.sehfan8_gui },
		markdownH2Delimiter = { fg = sehfan.sehfan11_gui },
		markdownH3Delimiter = { fg = sehfan.sehfan14_gui },
	}

	syntax.Comment = { fg = sehfan.sehfan3_gui }
	syntax.Conditional = { fg = sehfan.sehfan9_gui } -- normal if, then, else, endif, switch, etc.
	syntax.Keyword = { fg = sehfan.sehfan9_gui } -- normal for, do, while, etc.
	syntax.Repeat = { fg = sehfan.sehfan9_gui } -- normal any other keyword
	syntax.Function = { fg = sehfan.sehfan8_gui }
	syntax.Identifier = { fg = sehfan.sehfan9_gui } -- any variable name

	return syntax
end

theme.loadEditor = function()
	-- Editor highlight groups

	local editor = {
		NormalFloat = { fg = sehfan.fg, bg = sehfan.float }, -- normal text and background color
		ColorColumn = { fg = sehfan.none, bg = sehfan.sehfan1_gui }, --  used for the columns set with 'colorcolumn'
		Conceal = { fg = sehfan.disabled }, -- placeholder characters substituted for concealed text (see 'conceallevel')
		Cursor = { fg = sehfan.sehfan4_gui, bg = sehfan.none, style = "reverse" }, -- the character under the cursor
		CursorIM = { fg = sehfan.cursor, bg = sehfan.none, style = "reverse" }, -- like Cursor, but used when in IME mode
		Directory = { fg = sehfan.sehfan7_gui, bg = sehfan.none }, -- directory names (and other special names in listings)
		DiffAdd = { fg = sehfan.sehfan14_gui, bg = sehfan.none, style = "reverse" }, -- diff mode: Added line
		DiffChange = { fg = sehfan.sehfan12_gui, bg = sehfan.none, style = "reverse" }, --  diff mode: Changed line
		DiffDelete = { fg = sehfan.sehfan11_gui, bg = sehfan.none, style = "reverse" }, -- diff mode: Deleted line
		DiffText = { fg = sehfan.sehfan15_gui, bg = sehfan.none, style = "reverse" }, -- diff mode: Changed text within a changed line
		EndOfBuffer = { fg = sehfan.disabled },
		ErrorMsg = { fg = sehfan.none },
		Folded = { fg = sehfan.disabled, sehfan.none, style = "italic" },
		FoldColumn = { fg = sehfan.sehfan7_gui },
		IncSearch = { fg = sehfan.none, bg = sehfan.sehfan4_gui, style = "reverse" },
		LineNr = { fg = sehfan.line_numbers },
		CursorLineNr = { fg = sehfan.accent },
		MatchParen = { fg = sehfan.sehfan15_gui, bg = sehfan.none, style = "bold" },
		ModeMsg = { fg = sehfan.accent },
		MoreMsg = { fg = sehfan.accent },
		NonText = { fg = sehfan.disabled },
		Pmenu = { fg = sehfan.text, bg = sehfan.contrast },
		PmenuSel = { fg = sehfan.accent, bg = sehfan.active },
		PmenuSbar = { fg = sehfan.text, bg = sehfan.contrast },
		PmenuThumb = { fg = sehfan.fg, bg = sehfan.accent },
		Question = { fg = sehfan.sehfan14_gui },
		QuickFixLine = { fg = sehfan.highlight, sehfan.sehfan6_gui, style = "reverse" },
		qfLineNr = { fg = sehfan.highlight, sehfan.sehfan6_gui, style = "reverse" },
		Search = { fg = sehfan.sehfan1_gui, bg = sehfan.sehfan6_gui, style = "reverse" },
		SpecialKey = { fg = sehfan.sehfan9_gui },
		SpellBad = { fg = sehfan.sehfan11_gui, bg = sehfan.none, style = "italic,undercurl" },
		SpellCap = { fg = sehfan.sehfan7_gui, bg = sehfan.none, style = "italic,undercurl" },
		SpellLocal = { fg = sehfan.sehfan8_gui, bg = sehfan.none, style = "italic,undercurl" },
		SpellRare = { fg = sehfan.sehfan9_gui, bg = sehfan.none, style = "italic,undercurl" },
		StatusLine = { fg = sehfan.fg, bg = sehfan.contrast },
		StatusLineNC = { fg = sehfan.text, bg = sehfan.disabled },
		StatusLineTerm = { fg = sehfan.fg, bg = sehfan.contrast },
		StatusLineTermNC = { fg = sehfan.text, bg = sehfan.disabled },
		TabLineFill = { fg = sehfan.fg },
		TablineSel = { fg = sehfan.sehfan8_gui, bg = sehfan.sehfan3_gui },
		Tabline = { fg = sehfan.fg },
		Title = { fg = sehfan.sehfan14_gui, bg = sehfan.none, style = "bold" },
		Visual = { fg = sehfan.none, bg = sehfan.selection },
		VisualNOS = { fg = sehfan.none, bg = sehfan.selection },
		WarningMsg = { fg = sehfan.sehfan15_gui },
		WildMenu = { fg = sehfan.sehfan12_gui, bg = sehfan.none, style = "bold" },
		CursorColumn = { fg = sehfan.none, bg = sehfan.active },
		CursorLine = { fg = sehfan.none, bg = sehfan.cursorlinefg },
		ToolbarLine = { fg = sehfan.fg, bg = sehfan.bg_alt },
		ToolbarButton = { fg = sehfan.fg, bg = sehfan.none, style = "bold" },
		NormalMode = { fg = sehfan.accent, bg = sehfan.none, style = "reverse" },
		InsertMode = { fg = sehfan.sehfan14_gui, bg = sehfan.none, style = "reverse" },
		ReplacelMode = { fg = sehfan.sehfan11_gui, bg = sehfan.none, style = "reverse" },
		VisualMode = { fg = sehfan.sehfan9_gui, bg = sehfan.none, style = "reverse" },
		CommandMode = { fg = sehfan.sehfan4_gui, bg = sehfan.none, style = "reverse" },
		Warnings = { fg = sehfan.sehfan15_gui },

		healthError = { fg = sehfan.error },
		healthSuccess = { fg = sehfan.sehfan14_gui },
		healthWarning = { fg = sehfan.sehfan15_gui },

		-- dashboard
		DashboardShortCut = { fg = sehfan.sehfan7_gui },
		DashboardHeader = { fg = sehfan.sehfan9_gui },
		DashboardCenter = { fg = sehfan.sehfan8_gui },
		DashboardFooter = { fg = sehfan.sehfan14_gui, style = "italic" },
	}

	-- Options:

	--Set transparent background
	if vim.g.sehfan_disable_background then
		editor.Normal = { fg = sehfan.fg, bg = sehfan.none } -- normal text and background color
		editor.SignColumn = { fg = sehfan.fg, bg = sehfan.none }
	else
		editor.Normal = { fg = sehfan.fg, bg = sehfan.bg } -- normal text and background color
		editor.SignColumn = { fg = sehfan.fg, bg = sehfan.bg }
	end

	-- Remove window split borders
	if vim.g.sehfan_borders then
		editor.VertSplit = { fg = sehfan.border }
	else
		editor.VertSplit = { fg = sehfan.bg }
	end

	return editor
end

theme.loadTerminal = function()
	vim.g.terminal_color_0 = sehfan.sehfan1_gui
	vim.g.terminal_color_1 = sehfan.sehfan11_gui
	vim.g.terminal_color_2 = sehfan.sehfan14_gui
	vim.g.terminal_color_3 = sehfan.sehfan13_gui
	vim.g.terminal_color_4 = sehfan.sehfan9_gui
	vim.g.terminal_color_5 = sehfan.sehfan15_gui
	vim.g.terminal_color_6 = sehfan.sehfan8_gui
	vim.g.terminal_color_7 = sehfan.sehfan5_gui
	vim.g.terminal_color_8 = sehfan.sehfan3_gui
	vim.g.terminal_color_9 = sehfan.sehfan11_gui
	vim.g.terminal_color_10 = sehfan.sehfan14_gui
	vim.g.terminal_color_11 = sehfan.sehfan13_gui
	vim.g.terminal_color_12 = sehfan.sehfan9_gui
	vim.g.terminal_color_13 = sehfan.sehfan15_gui
	vim.g.terminal_color_14 = sehfan.sehfan7_gui
	vim.g.terminal_color_15 = sehfan.sehfan6_gui
end

theme.loadTreeSitter = function()
	-- TreeSitter highlight groups

	local treesitter = {
		TSAnnotation = { fg = sehfan.sehfan12_gui }, -- For C++/Dart attributes, annotations thatcan be attached to the code to denote some kind of meta information.
		TSCharacter = { fg = sehfan.sehfan14_gui }, -- For characters.
		TSConstructor = { fg = sehfan.sehfan9_gui }, -- For constructor calls and definitions: `=                                                                          { }` in Lua, and Java constructors.
		TSConstant = { fg = sehfan.sehfan13_gui }, -- For constants
		TSFloat = { fg = sehfan.sehfan15_gui }, -- For floats
		TSNumber = { fg = sehfan.sehfan15_gui }, -- For all number
		TSString = { fg = sehfan.sehfan14_gui }, -- For strings.

		TSAttribute = { fg = sehfan.sehfan15_gui }, -- (unstable) TODO: docs
		TSBoolean = { fg = sehfan.sehfan9_gui }, -- For booleans.
		TSConstBuiltin = { fg = sehfan.sehfan7_gui }, -- For constant that are built in the language: `nil` in Lua.
		TSConstMacro = { fg = sehfan.sehfan7_gui }, -- For constants that are defined by macros: `NULL` in C.
		TSError = { fg = sehfan.error }, -- For syntax/parser errors.
		TSException = { fg = sehfan.sehfan15_gui }, -- For exception related keywords.
		TSField = { fg = sehfan.sehfan4_gui }, -- For fields.
		TSFuncMacro = { fg = sehfan.sehfan7_gui }, -- For macro defined fuctions (calls and definitions): each `macro_rules` in Rust.
		TSInclude = { fg = sehfan.sehfan9_gui }, -- For includes: `#include` in C, `use` or `extern crate` in Rust, or `require` in Lua.
		TSLabel = { fg = sehfan.sehfan15_gui }, -- For labels: `label:` in C and `:label:` in Lua.
		TSNamespace = { fg = sehfan.sehfan4_gui }, -- For identifiers referring to modules and namespaces.
		TSOperator = { fg = sehfan.sehfan9_gui }, -- For any operator: `+`, but also `->` and `*` in C.
		TSParameter = { fg = sehfan.sehfan10_gui }, -- For parameters of a function.
		TSParameterReference = { fg = sehfan.sehfan10_gui }, -- For references to parameters of a function.
		TSProperty = { fg = sehfan.sehfan10_gui }, -- Same as `TSField`.
		TSPunctDelimiter = { fg = sehfan.sehfan8_gui }, -- For delimiters ie: `.`
		TSPunctBracket = { fg = sehfan.sehfan8_gui }, -- For brackets and parens.
		TSPunctSpecial = { fg = sehfan.sehfan8_gui }, -- For special punctutation that does not fall in the catagories before.
		TSStringRegex = { fg = sehfan.sehfan7_gui }, -- For regexes.
		TSStringEscape = { fg = sehfan.disabled }, -- For escape characters within a string.
		TSSymbol = { fg = sehfan.sehfan15_gui }, -- For identifiers referring to symbols or atoms.
		TSType = { fg = sehfan.sehfan9_gui }, -- For types.
		TSTypeBuiltin = { fg = sehfan.sehfan9_gui }, -- For builtin types.
		TSTag = { fg = sehfan.sehfan4_gui }, -- Tags like html tag names.
		TSTagDelimiter = { fg = sehfan.sehfan15_gui }, -- Tag delimiter like `<` `>` `/`
		TSText = { fg = sehfan.text }, -- For strings considesehfan11_gui text in a markup language.
		TSTextReference = { fg = sehfan.sehfan15_gui }, -- FIXME
		TSEmphasis = { fg = sehfan.sehfan10_gui }, -- For text to be represented with emphasis.
		TSUnderline = { fg = sehfan.fg, bg = sehfan.none, style = "underline" }, -- For text to be represented with an underline.
		TSStrike = {}, -- For strikethrough text.
		TSTitle = { fg = sehfan.sehfan10_gui, bg = sehfan.none, style = "bold" }, -- Text that is part of a title.
		TSLiteral = { fg = sehfan.fg }, -- Literal text.
		TSURI = { fg = sehfan.link }, -- Any URI like a link or email.        TSAnnotation =                                                                  { fg = sehfan.sehfan11_gui },    -- For C++/Dart attributes, annotations that can be attached to the code to denote some kind of meta information.
	}

	treesitter.TSComment = { fg = sehfan.sehfan3_gui }
	treesitter.TSConditional = { fg = sehfan.sehfan9_gui } -- For keywords related to conditionnals.
	treesitter.TSKeyword = { fg = sehfan.sehfan9_gui } -- For keywords that don't fall in previous categories.
	treesitter.TSRepeat = { fg = sehfan.sehfan9_gui } -- For keywords related to loops.
	treesitter.TSKeywordFunction = { fg = sehfan.sehfan8_gui }
	treesitter.TSFunction = { fg = sehfan.sehfan8_gui } -- For fuction (calls and definitions).
	treesitter.TSMethod = { fg = sehfan.sehfan7_gui } -- For method calls and definitions.
	treesitter.TSFuncBuiltin = { fg = sehfan.sehfan8_gui }
	treesitter.TSVariable = { fg = sehfan.accent } -- Any variable name that does not have another highlight.
	treesitter.TSVariableBuiltin = { fg = sehfan.accent }

	return treesitter
end

theme.loadLSP = function()
	-- Lsp highlight groups

	local lsp = {
		LspDiagnosticsDefaultError = { fg = sehfan.error }, -- used for "Error" diagnostic virtual text
		LspDiagnosticsSignError = { fg = sehfan.error }, -- used for "Error" diagnostic signs in sign column
		LspDiagnosticsFloatingError = { fg = sehfan.error }, -- used for "Error" diagnostic messages in the diagnostics float
		LspDiagnosticsVirtualTextError = { fg = sehfan.error }, -- Virtual text "Error"
		LspDiagnosticsUnderlineError = { style = "undercurl", sp = sehfan.error }, -- used to underline "Error" diagnostics.
		LspDiagnosticsDefaultWarning = { fg = sehfan.sehfan15_gui }, -- used for "Warning" diagnostic signs in sign column
		LspDiagnosticsSignWarning = { fg = sehfan.sehfan15_gui }, -- used for "Warning" diagnostic signs in sign column
		LspDiagnosticsFloatingWarning = { fg = sehfan.sehfan15_gui }, -- used for "Warning" diagnostic messages in the diagnostics float
		LspDiagnosticsVirtualTextWarning = { fg = sehfan.sehfan15_gui }, -- Virtual text "Warning"
		LspDiagnosticsUnderlineWarning = { style = "undercurl", sp = sehfan.sehfan15_gui }, -- used to underline "Warning" diagnostics.
		LspDiagnosticsDefaultInformation = { fg = sehfan.sehfan10_gui }, -- used for "Information" diagnostic virtual text
		LspDiagnosticsSignInformation = { fg = sehfan.sehfan10_gui }, -- used for "Information" diagnostic signs in sign column
		LspDiagnosticsFloatingInformation = { fg = sehfan.sehfan10_gui }, -- used for "Information" diagnostic messages in the diagnostics float
		LspDiagnosticsVirtualTextInformation = { fg = sehfan.sehfan10_gui }, -- Virtual text "Information"
		LspDiagnosticsUnderlineInformation = { style = "undercurl", sp = sehfan.sehfan10_gui }, -- used to underline "Information" diagnostics.
		LspDiagnosticsDefaultHint = { fg = sehfan.sehfan9_gui }, -- used for "Hint" diagnostic virtual text
		LspDiagnosticsSignHint = { fg = sehfan.sehfan9_gui }, -- used for "Hint" diagnostic signs in sign column
		LspDiagnosticsFloatingHint = { fg = sehfan.sehfan9_gui }, -- used for "Hint" diagnostic messages in the diagnostics float
		LspDiagnosticsVirtualTextHint = { fg = sehfan.sehfan9_gui }, -- Virtual text "Hint"
		LspDiagnosticsUnderlineHint = { style = "undercurl", sp = sehfan.sehfan10_gui }, -- used to underline "Hint" diagnostics.
		LspReferenceText = { fg = sehfan.accent, bg = sehfan.highlight }, -- used for highlighting "text" references
		LspReferenceRead = { fg = sehfan.accent, bg = sehfan.highlight }, -- used for highlighting "read" references
		LspReferenceWrite = { fg = sehfan.accent, bg = sehfan.highlight }, -- used for highlighting "write" references
	}

	return lsp
end

theme.loadPlugins = function()
	-- Plugins highlight groups

	local plugins = {

		-- LspTrouble
		LspTroubleText = { fg = sehfan.text },
		LspTroubleCount = { fg = sehfan.sehfan9_gui, bg = sehfan.active },
		LspTroubleNormal = { fg = sehfan.fg, bg = sehfan.sidebar },

		-- Diff
		diffAdded = { fg = sehfan.sehfan14_gui },
		diffRemoved = { fg = sehfan.sehfan11_gui },
		diffChanged = { fg = sehfan.sehfan15_gui },
		diffOldFile = { fg = sehfan.yelow },
		diffNewFile = { fg = sehfan.sehfan12_gui },
		diffFile = { fg = sehfan.sehfan7_gui },
		diffLine = { fg = sehfan.comments },
		diffIndexLine = { fg = sehfan.sehfan9_gui },

		-- Neogit
		NeogitBranch = { fg = sehfan.sehfan10_gui },
		NeogitRemote = { fg = sehfan.sehfan9_gui },
		NeogitHunkHeader = { fg = sehfan.fg, bg = sehfan.highlight },
		NeogitHunkHeaderHighlight = { fg = sehfan.sehfan7_gui, bg = sehfan.contrast },
		NeogitDiffContextHighlight = { fg = sehfan.bg_alt, bg = sehfan.contrast },
		NeogitDiffDeleteHighlight = { fg = sehfan.sehfan11_gui },
		NeogitDiffAddHighlight = { fg = sehfan.sehfan14_gui },

		-- GitGutter
		GitGutterAdd = { fg = sehfan.sehfan14_gui }, -- diff mode: Added line |diff.txt|
		GitGutterChange = { fg = sehfan.sehfan15_gui }, -- diff mode: Changed line |diff.txt|
		GitGutterDelete = { fg = sehfan.sehfan11_gui }, -- diff mode: Deleted line |diff.txt|

		-- GitSigns
		GitSignsAdd = { fg = sehfan.sehfan14_gui }, -- diff mode: Added line |diff.txt|
		GitSignsAddNr = { fg = sehfan.sehfan14_gui }, -- diff mode: Added line |diff.txt|
		GitSignsAddLn = { fg = sehfan.sehfan14_gui }, -- diff mode: Added line |diff.txt|
		GitSignsChange = { fg = sehfan.sehfan15_gui }, -- diff mode: Changed line |diff.txt|
		GitSignsChangeNr = { fg = sehfan.sehfan15_gui }, -- diff mode: Changed line |diff.txt|
		GitSignsChangeLn = { fg = sehfan.sehfan15_gui }, -- diff mode: Changed line |diff.txt|
		GitSignsDelete = { fg = sehfan.sehfan11_gui }, -- diff mode: Deleted line |diff.txt|
		GitSignsDeleteNr = { fg = sehfan.sehfan11_gui }, -- diff mode: Deleted line |diff.txt|
		GitSignsDeleteLn = { fg = sehfan.sehfan11_gui }, -- diff mode: Deleted line |diff.txt|

		-- Telescope
		TelescopePromptBorder = { fg = sehfan.sehfan8_gui },
		TelescopeResultsBorder = { fg = sehfan.sehfan9_gui },
		TelescopePreviewBorder = { fg = sehfan.sehfan14_gui },
		TelescopeSelectionCaret = { fg = sehfan.sehfan9_gui },
		TelescopeSelection = { fg = sehfan.sehfan9_gui },
		TelescopeMatching = { fg = sehfan.sehfan8_gui },
		TelescopeNormal = { fg = sehfan.fg, bg = sehfan.float },

		-- NvimTree
		NvimTreeRootFolder = { fg = sehfan.sehfan7_gui, style = "bold" },
		NvimTreeGitDirty = { fg = sehfan.sehfan15_gui },
		NvimTreeGitNew = { fg = sehfan.sehfan14_gui },
		NvimTreeImageFile = { fg = sehfan.sehfan15_gui },
		NvimTreeExecFile = { fg = sehfan.sehfan14_gui },
		NvimTreeSpecialFile = { fg = sehfan.sehfan9_gui, style = "underline" },
		NvimTreeFolderName = { fg = sehfan.sehfan10_gui },
		NvimTreeEmptyFolderName = { fg = sehfan.disabled },
		NvimTreeFolderIcon = { fg = sehfan.accent },
		NvimTreeIndentMarker = { fg = sehfan.disabled },
		LspDiagnosticsError = { fg = sehfan.error },
		LspDiagnosticsWarning = { fg = sehfan.sehfan15_gui },
		LspDiagnosticsInformation = { fg = sehfan.sehfan10_gui },
		LspDiagnosticsHint = { fg = sehfan.sehfan9_gui },

		-- WhichKey
		WhichKey = { fg = sehfan.accent, style = "bold" },
		WhichKeyGroup = { fg = sehfan.text },
		WhichKeyDesc = { fg = sehfan.sehfan7_gui, style = "italic" },
		WhichKeySeperator = { fg = sehfan.fg },
		WhichKeyFloating = { bg = sehfan.float },
		WhichKeyFloat = { bg = sehfan.float },

		-- LspSaga
		DiagnosticError = { fg = sehfan.error },
		DiagnosticWarning = { fg = sehfan.sehfan15_gui },
		DiagnosticInformation = { fg = sehfan.sehfan10_gui },
		DiagnosticHint = { fg = sehfan.sehfan9_gui },
		DiagnosticTruncateLine = { fg = sehfan.fg },
		LspFloatWinNormal = { bg = sehfan.contrast },
		LspFloatWinBorder = { fg = sehfan.sehfan9_gui },
		LspSagaBorderTitle = { fg = sehfan.sehfan8_gui },
		LspSagaHoverBorder = { fg = sehfan.sehfan10_gui },
		LspSagaRenameBorder = { fg = sehfan.sehfan14_gui },
		LspSagaDefPreviewBorder = { fg = sehfan.sehfan14_gui },
		LspSagaCodeActionBorder = { fg = sehfan.sehfan7_gui },
		LspSagaFinderSelection = { fg = sehfan.sehfan14_gui },
		LspSagaCodeActionTitle = { fg = sehfan.sehfan10_gui },
		LspSagaCodeActionContent = { fg = sehfan.sehfan9_gui },
		LspSagaSignatureHelpBorder = { fg = sehfan.sehfan13_gui },
		ReferencesCount = { fg = sehfan.sehfan9_gui },
		DefinitionCount = { fg = sehfan.sehfan9_gui },
		DefinitionIcon = { fg = sehfan.sehfan7_gui },
		ReferencesIcon = { fg = sehfan.sehfan7_gui },
		TargetWord = { fg = sehfan.sehfan8_gui },

		-- BufferLine
		BufferLineIndicatorSelected = { fg = sehfan.bg },
		BufferLineFill = { bg = sehfan.bg },

		-- Sneak
		Sneak = { fg = sehfan.bg, bg = sehfan.accent },
		SneakScope = { bg = sehfan.selection },

		-- Indent Blankline
		IndentBlanklineChar = { fg = sehfan.sehfan3_gui },
		IndentBlanklineContextChar = { fg = sehfan.sehfan3_gui },

		-- Illuminate
		illuminatedWord = { bg = sehfan.cursorlinefg },
		illuminatedCurWord = { bg = sehfan.cursorlinefg },

		-- nvim-dap
		DapBreakpoint = { fg = sehfan.sehfan14_gui },
		DapStopped = { fg = sehfan.sehfan15_gui },

		-- Hop
		HopNextKey = { fg = sehfan.accent, style = "bold" },
		HopNextKey1 = { fg = sehfan.sehfan8_gui, style = "bold" },
		HopNextKey2 = { fg = sehfan.sehfan3_gui },
		HopUnmatched = { fg = sehfan.comments },

		-- Fern
		FernBranchText = { fg = sehfan.sehfan3_gui },
	}
	-- Options:

	-- Disable nvim-tree background
	if vim.g.sehfan_disable_background then
		plugins.NvimTreeNormal = { fg = sehfan.fg, bg = sehfan.none }
	else
		plugins.NvimTreeNormal = { fg = sehfan.fg, bg = sehfan.sidebar }
	end

	if vim.g.sehfan_enable_sidebar_background then
		plugins.NvimTreeNormal = { fg = sehfan.fg, bg = sehfan.sidebar }
	else
		plugins.NvimTreeNormal = { fg = sehfan.fg, bg = sehfan.none }
	end

	return plugins
end

return theme
