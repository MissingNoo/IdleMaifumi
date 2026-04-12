if (state.current_state != "Idle" && state.current_state != "Walking") {
	exit;
}
if (!instance_exists(oAngy)) {
	//state.change("Idle");
	count = 0;
	new tween(self, "xscale", random_range(3.3, 3.6), 5).run()
	new tween(self, "yscale", random_range(2.2, 2.7), 5).run()
	anger++;
	if (anger > 10) {
		spd = 3;
		talk(random_phrase("angry"));
		state.change("Walk");
		instance_create_depth(x, y, depth - 10, oAngy);
		anger = 0;
	}
}
