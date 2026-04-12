soil = undefined;
if (is_undefined(global.farmplots[$ soilid])) {
	soil = new Soil(soilid);
} else {
	var _soil = variable_clone(global.farmplots[$ soilid]);
	var _names = struct_get_names(_soil);
	soil = new Soil(soilid);
	for (var i = 0; i < array_length(_names); i++) {
		soil[$ _names[i]] = _soil[$ _names[i]];
	}
}
off_direction = 1;
crop_offset = 0;
last_crop = undefined;
alpha = 1;
