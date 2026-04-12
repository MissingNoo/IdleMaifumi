switch (room) {
	case rPond:
		min_x = 221 + (abs(sprite_width) / 4);
		break;
	default:
		min_x = 84 + (abs(sprite_width) / 2);
		break;
}

if (!is_undefined(global.data[$ "last_click"])) {
	if (state.current_state == "Idle" || state.current_state == "Walking") {
		state.change("Walk");
	}
}
anger = clamp(anger - 0.02, 0, 15);
state.step();
x = clamp(x, min_x, max_x);
yscale = lerp(yscale, 3, 0.3);
xscale = lerp(xscale, 3, 0.3);
if (room == rDeathPunch) {
	instance_destroy();
}
