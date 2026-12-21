--==== windowrules ======

-- local floatingWindow()
hl.window_rule({
	match = { title = "footFloat" },
	animation = "popin",
	float = true,
	center = true,
	rounding_power = 10,
	size = { 1100, 700 },
	border_color = { colors = { "rgba(3c6effff)", "rgba(4f45feff)" }, angle = 45 },
})

hl.window_rule({
	match = { class = "xdg-desktop-portal-gtk" },
	animation = "popin",
	center = true,
	size = { 1100, 700 },
	border_color = { colors = { "rgba(ac6e88ae)", "rgba(42f14afe)", "rgba(4f457efe)" }, angle = 45 },
})

hl.window_rule({
	match = { title = "Picture-in-Picture" },
	float = true,
	rounding_power = 10,
	animation = "popin",
})

hl.window_rule({
	match = { class = "hyprland-share-picker" },
	float = true,
	rounding_power = 10,
	animation = "popin",
})

hl.window_rule({
	match = { class = "obsidian" },
	workspace = 3,
	animation = "popin",
	no_blur = false,
	opaque = true,
})

hl.window_rule({
	match = { class = "zen-beta" },
	animation = "slide 45%",
	min_size = { 950, 700 },
	no_blur = true,
	opaque = true,
	allows_input = true, -- force window to allow input
	-- confine_pointer = true,      -- lock mouse
})

hl.window_rule({
	match = { title = "Little Zen", class = "zen-beta" },
	animation = "popin",
	min_size = { 950, 700 },
	no_blur = true,
	opaque = true,
	float = true,
	center = true,
	confine_pointer = true, -- lock mouse
})

hl.window_rule({
	match = { class = "brave-origin" },
	workspace = 3,
	border_size = 0,
	animation = "slide",
	no_blur = true,
	opaque = true,
	allows_input = true, -- force window to allow input
	-- confine_pointer = true,      -- lock mouse
})

hl.window_rule({
	match = { class = "dev.zed.Zed", title = "Zed — Settings" },
	float = true,
	center = true,
	border_size = 3,
	border_color = { colors = { "rgba(33ccffee)", "rgba(0daf99ee)", "rgba(0daab455)" }, angle = 45 },
})

hl.window_rule({
	match = { class = "dev.noctalia.Noctalia" },
	float = true,
	size = "monitor_w*0.5625 monitor_h*0.85",
})

hl.window_rule({ match = { class = "com.obsproject.Studio" }, workspace = 8 })

hl.window_rule({
	match = { class = "com.gabm.satty" },
	size = { 1300, 900 },
	animation = "slide",
	float = true,
	center = true,
	no_blur = true,
	no_shadow = true,
})

hl.window_rule({
	match = { class = "imv" },
	float = true,
	center = false,
})

hl.window_rule({
	match = { class = "org.kde.filelight" },
	float = true,
	size = { 1000, 700 },
})

hl.window_rule({
	match = { class = "mpv" },
	max_size = { 1920, 900 },
	float = true,
	center = false,
	opaque = true,
	no_shadow = true,
})

-- layer rules
-- =====================
hl.layer_rule({
	name = "noctalia",
	match = {
		namespace = "^noctalia-(bar-.+|notification|dock|panel|attached-panel|osd)$",
	},
	ignore_alpha = 0.5,
	animation = "popin 45",
	blur = true,
	blur_popups = true,
	dim_around = false,
})

hl.layer_rule({
	name = "noctalia-no-anim",
	match = {
		namespace = "^noctalia-(bar-.+|notification|dock|panel|attached-panel|osd|window-switcher)$",
	},
	no_anim = true,
})

hl.layer_rule({
	name = "noctalia-blur",
	match = {
		namespace = "^noctalia-(bar-.+|notification|dock|panel|attached-panel|osd|window-switcher)$",
	},
	ignore_alpha = 0.5,
	blur = true,
	blur_popups = true,
})

-- == workspaces rules ====

local function workspace_rules(ws_num, name, is_persistent, layout)
	hl.workspace_rule({
		workspace = ws_num,
		default_name = name,
		persistent = is_persistent,
		layout = layout,
		no_rounding = false,
	})
end

-- workspace_rules(ws number, name of workspace, if its persistent, layout name, if its decorate)
workspace_rules("1", "void", true, "scrolling")
workspace_rules("2", "infinity", true, "scrolling")
workspace_rules("3", "recursion", true, "scrolling")
workspace_rules("4", "prism", false, "scrolling")
workspace_rules("5", "pi", false, "scrolling")
workspace_rules("6", "404", false, "master")
workspace_rules("7", "null", false, "scrolling")
workspace_rules("8", "camelCase", false, "dwindle")
workspace_rules("9", "flow", false, "scrolling")
workspace_rules("10", "prime", false, "scrolling")
