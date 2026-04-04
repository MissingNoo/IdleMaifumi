x = clamp(x, min_x, max_x);
anger = clamp(anger - 0.02, 0, 15);
if (!is_undefined(global.data[$"last_click"])) {
	state.change("Walk");
}
state.step();
yscale = lerp(yscale, 3, 0.3);
xscale = lerp(xscale, 3, 0.3);
if (room == rDeathPunch) {
	instance_destroy();
}