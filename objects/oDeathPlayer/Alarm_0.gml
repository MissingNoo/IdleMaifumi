instance_create_depth(
	choose(oDeathPlayer.x - (wport / 2) - 20, oDeathPlayer.x + (wport / 2) + 20),
	y - 25,
	depth + 1,
	oDeathEnemy
);
alarm[0] = irandom_range(30, 120 - (oDeathPlayer.time / 10));
