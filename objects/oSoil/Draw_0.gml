if (!is_undefined(last_crop)) {
	var _scale = off_direction == 1 ? 3 : 2;
	draw_sprite_ext(last_crop, 2, x, y - crop_offset, _scale, _scale, 0, c_white, alpha);
}
if (!is_undefined(soil.crop) && off_direction != -1) {
	draw_sprite_ext(soil.crop.sprite, soil.crop.stage, x, y, 3, 3, 0, c_white, 1);
}

draw_self();
