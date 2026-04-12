x = oMaifumi.x + (xoff * sign(oMaifumi.image_xscale));
y = oMaifumi.y + yoff;
image_xscale = xscale;
image_yscale = yscale;
count++;
if (count > 60) {
	image_alpha -= step;
	if (image_alpha < 0) {
		instance_destroy();
	}
}
if (ended && image_index < 3) {
	image_index = 3;
}
