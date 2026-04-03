image_index = soil.watered ? 1 : 0;
if (!is_undefined(last_crop)) {
	crop_offset = clamp(crop_offset + (1 * off_direction), 0, 32);
	if (crop_offset >= 28) {
		alpha =  clamp(alpha - (0.1 * off_direction), 0, 1);
		if (alpha <= 0) {
			last_crop = undefined;
			crop_offset = 0;
			alpha = 1;
		}
	}
	if (off_direction == -1 and crop_offset <= 5) {
		last_crop = undefined;
		off_direction = 1;
	}
}