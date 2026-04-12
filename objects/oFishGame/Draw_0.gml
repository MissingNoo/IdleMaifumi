///
if (!got_fish) {
	exit;
}
var in_area = abs(abs(reelpos) - abs(fishpos)) <= 12;
var _x = x + 40;
var _y = y - (sprite_get_height(sFishBar) * 2);
draw_sprite_ext(
	sFishBar,
	0,
	_x,
	_y,
	2,
	2,
	0,
	c_white,
	1
);
//reel

draw_sprite_ext(sFishBar, 1, _x, _y + reelpos, 2, 2, 0, c_white, 1);
draw_sprite_ext(sFishBar, 2, _x, _y + fishpos, 2, 0.5, 0, in_area ? c_green : c_red, 1);
var _y2 = _y + sprite_get_height(sFishBar);
var yy = (sprite_get_height(sFishBar) * 2) * percent / 100;
var _color = c_red;
if (percent > 30) {
	_color = c_orange;
}
if (percent > 60) {
	_color = c_green;
}
draw_set_colour(_color);
draw_rectangle(_x - 30, _y2, _x - 20, _y2 - yy, false);
//draw_set_colour(c_black);
//draw_text(x + 20, y, $"{reelpos}:{fishpos}:{percent}");
draw_set_colour(c_white);
