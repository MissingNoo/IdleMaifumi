image_index = soil.watered ? 1 : 0;
if (!is_undefined(soil.crop) and soil.crop.stage < 2) {
	soil.crop.time++;
	if (soil.crop.time > soil.crop.growth_time) {
		soil.crop.time = 0;
		soil.crop.stage++;
	}
}