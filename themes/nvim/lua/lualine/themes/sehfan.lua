local colors = require("sehfan.colors")

local sehfan = {}

sehfan.normal = {
	a = { fg = colors.bg, bg = colors.accent, gui = "bold" },
	b = { fg = colors.title, bg = colors.active },
	c = { fg = colors.fg, bg = colors.selection },
}

sehfan.insert = {
	a = { fg = colors.bg, bg = colors.sehfan14_gui, gui = "bold" },
	b = { fg = colors.title, bg = colors.active },
}

sehfan.visual = {
	a = { fg = colors.bg, bg = colors.sehfan9_gui, gui = "bold" },
	b = { fg = colors.title, bg = colors.active },
}

sehfan.replace = {
	a = { fg = colors.bg, bg = colors.sehfan11_gui, gui = "bold" },
	b = { fg = colors.title, bg = colors.active },
}

sehfan.command = {
	a = { fg = colors.bg, bg = colors.sehfan15_gui, gui = "bold" },
	b = { fg = colors.title, bg = colors.active },
}

sehfan.inactive = {
	a = { fg = colors.disabled, bg = colors.bg, gui = "bold" },
	b = { fg = colors.disabled, bg = colors.bg },
	c = { fg = colors.disabled, bg = colors.selection },
}

return sehfan
