if (lerpto != x) {
	if (lerpto < x) {
    	image_xscale = -1;
    } else {
    	image_xscale = 1;
    }
}

on_left = collision_line(x, y - 10, x - reach, y - 10, oDeathEnemy, false, true);
on_right = collision_line(x, y - 10, x + reach, y - 10, oDeathEnemy, false, true);
var colors = [c_red, c_blue, c_yellow];
var enemies = [];
with (oDeathEnemy) {
    array_push(enemies, [self.id, distance_to_object(oDeathPlayer)]);
}
array_sort(enemies, function (f, s) {
    if (f[1] > s[1]) {
    	return true;
    }
    return false;
});
for (var i = 0; i < array_length(enemies); i++) {
    if (i >= 2) break;
	with (enemies[i][0]) {
    	is_next = i == 0;
        is_second = i == 1;
    }
}
attack(vk_left, on_left);
attack(vk_right, on_right);
x = lerp(x, lerpto, .65);
if (keyboard_check_pressed(ord("R"))) {
	room_restart();
}