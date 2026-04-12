if (room != rDeathPunch && !instance_exists(oMaifumi)) {
	instance_create_depth(352, 336, -1000, oMaifumi);
}
if (device_mouse_check_button_pressed(0, mb_left)) {
	#region Inside play area
	if (
		!instance_exists(oAngy)
		&& instance_exists(oMaifumi)
		&& point_distance(mouse_x, oMaifumi.y, oMaifumi.x, oMaifumi.y)
			> abs(oMaifumi.sprite_width) / 2
		&& point_in_rectangle(
			mouse_x,
			mouse_y,
			global.data.play_area[0],
			global.data.play_area[1],
			global.data.play_area[2],
			global.data.play_area[3]
		)
	) {
		instance_create_depth(mouse_x, mouse_y, -1000, oClick);
		global.data.last_click = mouse_x;
		oMaifumi.count = 0;
	}
	#endregion
}
if (keyboard_check_pressed(vk_home)) {
	fade_area(function() {
		room_goto(room == rGarden ? rInside : rGarden);
		unfade_area();
	});
}
if (global.data.xp >= global.data.need_xp) {
	global.data.xp -= global.data.need_xp;
	global.data.need_xp += 10;
	global.data.level++;
}

#region grow plants
struct_foreach(global.farmplots, function(i, plot) {
	var crop = plot.crop;
	if (!is_undefined(crop) && crop.stage < 2) {
		crop.time += plot.watered ? 1 : 0.5;
		if (crop.time > crop.growth_time) {
			crop.time = 0;
			crop.stage++;
			if (crop.stage == 2 && room != rGarden) {
				talk(random_phrase("plant_grew"));
			}
		}
	}
});
#endregion

draw_coins = lerp(draw_coins, global.data.coins, 0.1);
