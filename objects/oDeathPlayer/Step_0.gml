aftertimer -= 1;
if (aftertimer <= 0) {
	aftertimer = 1;
	array_push(afterimages, {x, y, sprite_index, image_index, image_xscale});
	if (array_length(afterimages) > 8) {
		array_shift(afterimages);
	}
}
time = clamp(time + 0.1, 1, 500);
if (lerpto != x) {
	sprite_index = sMaiRun;
	if (lerpto < x) {
		image_xscale = -2;
	} else {
		image_xscale = 2;
	}
} else {
	sprite_index = sMaiIdle;
}

on_left = collision_line(x, y - 10, x - reach, y - 10, oDeathEnemy, false, true);
on_right = collision_line(x, y - 10, x + reach, y - 10, oDeathEnemy, false, true);
var colors = [c_red, c_blue, c_yellow];
var enemies = [];
with (oDeathEnemy) {
	array_push(enemies, [self.id, distance_to_object(oDeathPlayer)]);
}
array_sort(enemies, function(f, s) {
	if (f[1] > s[1]) {
		return true;
	}
	return false;
});
for (var i = 0; i < array_length(enemies); i++) {
	if (i >= 2) {
		break;
	}
	with (enemies[i][0]) {
		is_next = i == 0;
		is_second = i == 1;
	}
}
attack(vk_left, on_left);
attack(vk_right, on_right);
x = lerp(x, lerpto, 0.5);
if (abs(x - lerpto) <= 0.3) {
	x = round(x);
	lerpto = round(lerpto);
}
if (keyboard_check_pressed(ord("R"))) {
	room_restart();
}
txscale = lerp(txscale, 2, 0.2);
tyscale = lerp(tyscale, 2, 0.2);
text_angle = lerp(text_angle, 0, 0.2);
