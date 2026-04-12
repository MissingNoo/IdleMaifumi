speed = 2;
jump = irandom_range(0, 100) >= 95;
if (jump) {
	image_blend = c_yellow;
}
image_xscale = 2;
image_yscale = 2;
dead = false;
deadset = false;
vspd = random_range(0.1, 0.3);
spd = random_range(2.2, 2.7);
