if (is_undefined(soil.crop)) {
	exit;
}
off_direction = 1;
last_crop = soil.crop.sprite;
var _harvested = soil.harvest();
if (!_harvested) {
	last_crop = undefined;
}
