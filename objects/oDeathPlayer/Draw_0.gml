draw_set_colour(on_left ? c_red : c_white);
draw_line_width(x, y - 10, x - reach, y - 10, 2);
draw_set_colour(on_right ? c_red : c_white);
draw_line_width(x, y - 10, x + reach, y - 10, 2);
draw_set_colour(c_white);
draw_rectangle_colour(
	x - 500,
	y,
	x + 500,
	y + 200,
	#D4647E,
	#D4647E,
	#D4647E,
	#D4647E,
	false
);

for (var alpha = 0.8, i = array_length(afterimages) - 1; i >= 0; i--) {
	var img = afterimages[i];
	if (abs(x - img.x) >= 0.3) {
		draw_sprite_ext(
			img.sprite_index,
			img.image_index,
			img.x,
			img.y,
			img.image_xscale,
			abs(img.image_xscale),
			0,
			#FFDAE0,
			alpha
		);
	}
	alpha -= 1 / array_length(afterimages);
}

draw_self();
draw_text_colour(x, y, abs(x - lerpto), c_black, c_black, c_black, c_black, 1);
