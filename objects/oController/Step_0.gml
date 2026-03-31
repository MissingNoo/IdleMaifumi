if (device_mouse_check_button_pressed(0, mb_left)) {
	#region Inside play area
	if (!instance_exists(oAngy) and instance_exists(oMaifumi) and point_distance(mouse_x, oMaifumi.y, oMaifumi.x, oMaifumi.y) > abs(oMaifumi.sprite_width) / 2 and point_in_rectangle(mouse_x, mouse_y, global.data.play_area[0], global.data.play_area[1], global.data.play_area[2], global.data.play_area[3])) {
		instance_create_depth(mouse_x, mouse_y, -1000, oClick);
		global.data.last_click = mouse_x;
		oMaifumi.count = 0;
	}
	#endregion
}
if (keyboard_check_pressed(vk_home)) {
	fade_area(function () {oBG.image_index = 1; unfade_area();});
}