-----------------------
---- LOOK AND FEEL ----

hl.config({
	animations = { enabled = true },
	general = {
		gaps_in = 3,
		gaps_out = 7,
		border_size = 1,
		resize_corner = 0,
		resize_on_border = false, -- true to enable resizing windows by clicking and dragging on borders and gaps
		allow_tearing = false,
		layout = "master", -- scrolling, dwindle, master
		col = {
			-- active_border = { colors = { "rgba(ffffffff)", "rgba(000f99ee)" }, angle = 45 },
			active_border = { colors = { "rgba(eeeeeeff)" } },
			inactive_border = "rgba(59595955)",
		},
		snap = {
			enabled = true,
			border_overlap = true,
		},
	},

	decoration = {
		rounding = 12,
		rounding_power = 6,
		active_opacity = 1.0,
		inactive_opacity = 0.66,

		blur = {
			enabled = true,
			size = 7,
			passes = 1,
			vibrancy = 0.1696,
		},

		-- motion_blur = {
		-- 	enabled = true,
		-- 	samples = 5,
		-- },
		--
		wobble = {
			enabled = true,
			mesh = 12,
			stiffness = 200,
			damping = 12,
			mass = 1,
			intensity = 0.9,
			value_epsilon = 0.25,
			velocity_epsilon = 2,
		},

		glow = {
			enabled = true,
			range = 2,
			color = "0xee145656",
			color_inactive = "0xffff5500",
			render_power = 1,
		},
	},
})

---------------
-- Layout ----

hl.config({
	-- scrolling layout
	scrolling = {
		column_width = 0.567,
		direction = "right",
		fullscreen_on_one_column = true,
		focus_fit_method = 1, -- 0 = center, 1 = fit on focus
		follow_focus = true, -- Auto-scroll to keep focused window visible
		follow_min_visible = 0.4, -- Minimum fraction visible to follow focus
		explicit_column_widths = "0.333, 0.5, 0.667, 0.75, 0.88, 1.0", -- Presets for resizing
		wrap_focus = true,
		wrap_swapcol = true,
	},

	-- master layout
	master = {
		new_status = "master", -- New windows become master
		new_on_top = true, -- Place new windows at top
		-- special_scale_factor = 0.5, -- Size of special workspace windows
	},

	-- dwindle layout
	dwindle = {
		preserve_split = true, -- Maintain split structure
		force_split = nil, -- Auto-split: "v"=vertical, "h"=horizontal
	},
})
