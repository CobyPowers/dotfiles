local ANIM_SPEED_SCALAR = 0.5
local ANIM_ENABLED = false

-- Default beziers
hl.curve("easeOutQuint", { type = "bezier", points = { { 0.23, 1 }, { 0.32, 1 } } })
hl.curve("easeInOutCubic", { type = "bezier", points = { { 0.65, 0.05 }, { 0.36, 1 } } })
hl.curve("linear", { type = "bezier", points = { { 0, 0 }, { 1, 1 } } })
hl.curve("almostLinear", { type = "bezier", points = { { 0.5, 0.5 }, { 0.75, 1 } } })
hl.curve("quick", { type = "bezier", points = { { 0.15, 0 }, { 0.1, 1 } } })
hl.curve("overshoot", { type = "bezier", points = { { 0.5, 0.9 }, { 0.1, 1.1 } } })

-- Default springs
hl.curve("easy", { type = "spring", mass = 1, stiffness = 500, dampening = 35 })
hl.curve("rubber", { type = "spring", mass = 1, stiffness = 200, dampening = 15 })

-- Animations
hl.animation({ leaf = "global", enabled = true, speed = ANIM_SPEED_SCALAR * 3, bezier = "quick" })
hl.animation({
	leaf = "windows",
	enabled = ANIM_ENABLED,
	speed = ANIM_SPEED_SCALAR * 3,
	spring = "easy",
	style = "slide",
})
hl.animation({
	leaf = "workspaces",
	enabled = ANIM_ENABLED,
	speed = ANIM_SPEED_SCALAR * 5,
	bezier = "quick",
	style = "slide",
})
hl.animation({
	leaf = "specialWorkspaceIn",
	enabled = ANIM_ENABLED,
	speed = ANIM_SPEED_SCALAR * 2,
	bezier = "quick",
	style = "slide top",
})
hl.animation({
	leaf = "specialWorkspaceOut",
	enabled = ANIM_ENABLED,
	speed = ANIM_SPEED_SCALAR * 2,
	bezier = "quick",
	style = "slide bottom",
})
