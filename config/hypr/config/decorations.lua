hl.config({
	general = {
		gaps_in = 2,
		gaps_out = 6,
		-- border_size = 2,
		border_size = 1,
		extend_border_grab_area = 16,
		resize_on_border = false,
	},
	decoration = {
		dim_special = 0.3,
		--rounding = 16,
		rounding = 0,
		active_opacity = 1,
		inactive_opacity = 0.75,
		fullscreen_opacity = 1,
		blur = {
			size = 5,
			passes = 4,
			special = true,
		},
	},
})
