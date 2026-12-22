-- Animate the cursor so it glides between positions instead of teleporting.
require("smear_cursor").setup({
	-- Use an explicit accent so the cursor never blends into search/visual
	-- highlights (the theme's light cursor vanished on #cccccc backgrounds).
	cursor_color = "#FFAA88",
	cursor_color_insert_mode = "#FFAA88",
	particles_enabled = false,
	stiffness = 0.8,
	trailing_stiffness = 0.5,
	stiffness_insert_mode = 0.6,
	trailing_stiffness_insert_mode = 0.6,
	damping = 0.95,
	damping_insert_mode = 0.95,
})
