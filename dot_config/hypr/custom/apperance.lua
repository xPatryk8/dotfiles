hl.config({
	general = {
		border_size = 1,
		gaps_in = 3,
		gaps_out = 1,

		col = {
			active_border = "#30343E",
			inactive_border = "#000000",
		},

		layout = "scrolling",
	},

	decoration = {
		active_opacity = 1.0,
		inactive_opacity = 1.0,

		shadow = {
			enabled = false,
		},

		blur = {
			enabled = true,
			size = 4,
			passes = 2,
			vibrancy = 0.3,
		},
	},
	cursor = {
		hide_on_key_press = true,
		inactive_timeout = 20,
	},
})

hl.workspace_rule({ workspace = "s[true]", gaps_out = 60, gaps_in = 0 })

hl.window_rule({
	name = "special-rule",
	match = { float = false, workspace = "s[true]" },
	border_size = 0,
})

hl.window_rule({
	name = "pinned_border",
	match = { pin = true },
	border_color = "#FF0000",
})

hl.curve("overshoot", { type = "bezier", points = { { 0.5, 0.9 }, { 0.1, 1.1 } } })
hl.curve("almostLinear", { type = "bezier", points = { { 0.5, 0.5 }, { 0.75, 1 } } })

hl.animation({ leaf = "windows", enabled = true, speed = 1.00, bezier = "overshoot", style = "popin " })
hl.animation({ leaf = "workspaces", enabled = true, speed = 1.00, bezier = "almostLinear", style = "slide" })
