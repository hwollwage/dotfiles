-- ====================
-- ANIMATIONS.lua
-- ====================

hl.curve("fast", { type = "bezier", points = { { 0.1, 1 }, { 0.1, 1 } } })

hl.config({
	animations = {
		enabled = true,
	},
})

hl.animation({
	leaf = "windows",
	enabled = true,
	speed = 1,
	bezier = "fast",
	style = "slide right",
})

hl.animation({
	leaf = "workspaces",
	enabled = true,
	speed = 1,
	bezier = "default",
	style = "slide",
})

hl.animation({
	leaf = "layersOut",
	enabled = true,
	speed = 4,
	bezier = "fast",
	style = "fade",
})

-- swaync control center
hl.layer_rule({
	match = { namespace = "swaync-control-center" },
	animation = "slide left",
})
