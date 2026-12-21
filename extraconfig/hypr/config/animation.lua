-- shortcut function for animation
local function spring_anim(status, speeed, leaf, spring_name, style)
	hl.animation({
		enabled = status,
		leaf = leaf,
		speed = speeed,
		spring = spring_name,
		style = style,
	})
end

local function bezier_anim(status, speeed, leaf, bezier_name, style)
	hl.animation({
		enabled = status,
		speed = speeed,
		leaf = leaf,
		bezier = bezier_name,
		style = style,
	})
end

local function spring_curve(curve_name, mass_p, stiffness_p, dampening_p)
	hl.curve(curve_name, { type = "spring", mass = mass_p, stiffness = stiffness_p, dampening = dampening_p })
end

local function bezier_curve(curve_name, x1, y1, x2, y2)
	hl.curve(curve_name, { type = "bezier", points = { { x1, y1 }, { x2, y2 } } })
end

-- springs; ref: The more “stiffness”, the more speed, and the more “dampening”, the less bounce :>
spring_curve("easy", 1, 71.2633, 15.8273644)
spring_curve("hardy", 2, 76.431, 13)
spring_curve("dannit", 1, 71.2633, 10.45646)
spring_curve("rubber", 3, 100, 10)
spring_curve("lazy", 1, 40, 20)

-- bezier
bezier_curve("ease", 0, 0.55, 0.45, 1)
bezier_curve("easeInSine", 0.12, 0, 0.39, 0)
bezier_curve("easeOutSine", 0.61, 1, 0.88, 1)
bezier_curve("easeOutQuint", 0.23, 1, 0.32, 1)
bezier_curve("easeInOutCubic", 0.65, 0.05, 0.36, 1)
bezier_curve("easeInOutBack", 0.68, -0.6, 0.32, 1.6)
bezier_curve("easeInOutBounce", 0.65, 0.05, 0.36, 1)
bezier_curve("easeOutCirc", 0, 0.55, 0.45, 1)
bezier_curve("easeInOutElastic", 0.5, 1.8, 0.3, 0.8)

bezier_curve("overshoot", 0.5, 0.9, 0.1, 1.1)
bezier_curve("linear", 0, 0, 1, 1)
bezier_curve("almostLinear", 0.5, 0.5, 0.75, 1)
bezier_curve("quick", 0.15, 0, 0.1, 1)
bezier_curve("jumpDummy", 0.15, 0.05, 0.36, 1)
bezier_curve("smoooth", 0.55, 0.15, 0.06, 0.6)

-- Apply animations
-- =================================
bezier_anim(true, 10, "global", "default")
bezier_anim(true, 10, "fade", "easeOutCirc")
bezier_anim(true, 1.73, "fadeIn", "almostLinear")
bezier_anim(true, 1.73, "fadeOut", "almostLinear")
bezier_anim(true, 1.73, "layers", "easeOutCirc")
bezier_anim(true, 1.73, "layersIn", "easeOutCirc", "fade")
bezier_anim(true, 1.73, "layersOut", "linear", "fade")
bezier_anim(true, 1.73, "fadeLayersIn", "almostLinear")
bezier_anim(true, 1.73, "fadeLayersOut", "almostLinear")

spring_anim(true, 1.73, "windows", "easy")
spring_anim(true, 1.73, "windowsIn", "easy", "popin")
bezier_anim(true, 1.73, "windowsOut", "easeOutCirc", "gnomed")
bezier_anim(true, 1.73, "workspaces", "easeInOutCubic", "slide")
bezier_anim(true, 1.73, "workspacesIn", "jumpDummy", "slidefadevert")
bezier_anim(true, 1.73, "workspacesOut", "easeInOutBack", "slidefade")
bezier_anim(true, 1.73, "specialWorkspace", "smoooth", "slide")
bezier_anim(true, 1.73, "specialWorkspaceIn", "smoooth", "slidefade")
bezier_anim(true, 1.73, "specialWorkspaceOut", "easeOutSine", "slidefadevert")
bezier_anim(true, 1.73, "zoomFactor", "quick")
-- =================================
