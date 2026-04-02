//if (array_length(next) > 2) {
	//array_pop(next);
//}
current_char = clamp(current_char + type_speed, 1, string_length(text));
final_text = string_copy(text, 1, round(current_char));
if (current_char == string_length(text) and alarm_get(0) == -1) {
	alarm_set(0, 30);
}
if (disappear) {
	image_alpha -= 0.01;
	if (image_alpha <= 0) {
		if (array_length(next) == 0) {
			instance_destroy();
		} else {
			var _next = array_shift(next);
			do {
				_next = array_shift(next);
			} until (text != _next);
			text = _next;
			if (text == undefined) {
				instance_destroy();
			}
			current_char = 0;
			final_text = "";
			image_alpha = 1;
			disappear = false;
		}
	}
}
x = oMaifumi.x;
y = oMaifumi.y;