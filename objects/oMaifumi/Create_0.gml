///

randomize();
anger = 0;
spd = 2;
timer = irandom_range(0, 240);
count = 0;
min_x = 84 + (sprite_width / 2);
max_x = 623 - (sprite_width / 2);
global.data.play_area = [84, 31, 623, 335];
dest_x = undefined;
state = new AirState("Idle", self);
xscale = 3;
yscale = 3;
state
	.add("Idle", {
		enter: function() {
			speed = 0;
			sprite_index = sMaiIdle;
		},
		step: function() {
			count++;
			if (count >= timer) {
				state.change("Walk");
			}
		},
	});
state
	.add("Walk", {
		enter: function() {
			timer = irandom_range(60, 240);
			count = 0;
			direction = choose(180, 0);
			speed = spd;
			spd = 2;
			idle_count = irandom_range(30, 240);
			sprite_index = sMaiRun;
			if (!is_undefined(global.data[$ "last_click"])) {
				direction = point_direction(x, y, global.data.last_click, y);
				dest_x = global.data.last_click;
				global.data.last_click = undefined;
			}
		},
		step: function() {
			if (
				dest_x != undefined
				&& (
					abs(dest_x - x) < spd
						|| (!is_undefined(global.next_room) && (x == min_x || x == max_x))
				)
			) {
				dest_x = undefined;
				idle_count = 0;
				if (!is_undefined(global.next_room)) {
					oController
						.fade_area(function() {
							if (is_undefined(global.next_room)) {
								exit;
							}
							room = global.next_room;
							x = global.new_pos;
							oController.unfade_area();
							global.next_room = undefined;
						});
				}
			}
			if (is_undefined(dest_x)) {
				idle_count--;
			}

			if (
				(x + speed > max_x && direction == 0)
				|| (x - speed < min_x && direction == 180)
			) {
				if (!is_undefined(dest_x)) {
					dest_x = undefined;
					idle_count = 0;
				} else {
					direction = direction == 0 ? 180 : 0;
				}
			}
			switch (direction) {
				case 0:
					image_xscale = 3;
					break;
				case 180:
					image_xscale = -3;
					break;
			}
			if (idle_count <= 0) {
				state.change("Idle");
			}
		},
		leave: function() {
			if (irandom_range(0, 100) >= 85) {
				talk(random_phrase("idle"));
			}
		},
	});
state
	.add("Fishing", {
		enter: function() {
			image_xscale = -4;
			sprite_index = sMaiIdle;
			instance_create_depth(0, 0, -1001, oFishGame);
		},
		step: function() {
			x = min_x;
			if (!instance_exists(oFishGame)) {
				state.change("Idle");
			}
		},
		draw: function() {
			draw_sprite_ext(
				sRod,
				0,
				x + (sprite_width / 6),
				y - (sprite_height / 4),
				(image_xscale + 1) * -1,
				(image_yscale - 1),
				0,
				c_white,
				1
			);
		},
		leave: function() {},
	});
depth = -1000;
//talk("Lorem ipsum dolor sit amet."); 
