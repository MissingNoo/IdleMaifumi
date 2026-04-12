draw_sprite_ext(
	sprite_index,
	image_index,
	x,
	y,
	xscale * sign(image_xscale),
	yscale,
	0,
	c_white,
	1
);
state.draw();
