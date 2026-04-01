current_char = clamp(current_char + type_speed, 1, string_length(text));
final_text = string_copy(text, 1, round(current_char));
if (current_char == string_length(text) and alarm_get(0) == -1) {
	alarm_set(0, 30);
}
if (disappear) {
	image_alpha -= 0.01;
	if (image_alpha <= 0) {
		instance_destroy();
	}
}
x = oMaifumi.x;
y = oMaifumi.y;