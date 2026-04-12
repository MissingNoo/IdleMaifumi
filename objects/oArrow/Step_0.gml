var dist = distance_to_point(mouse_x, mouse_y);
if (dist < 100) {
	image_alpha = 1 - (dist / 100);
} else {
	image_alpha = 0;
}
