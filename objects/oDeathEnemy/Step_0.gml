speed = 2 + (oDeathPlayer.time / 100) + clamp(oDeathPlayer.combo / 100, 0, 1);
if (dead) {
	if (!deadset) {
		deadset = true;
		direction += 180;
		speed *= spd;
	}
	image_xscale -= 0.02;
	image_yscale -= 0.02;
	speed += 0.7;
	vspeed -= vspd;
	image_alpha -= 0.02;
	image_angle += 20;
} else {
	direction = point_direction(x, y, oDeathPlayer.x, y);
}
