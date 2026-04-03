basedata = {
	coins : 0,
	level : 1,
	xp : 0,
	need_xp : 100,
	food: 50,
	fun : 67,
	last_click : undefined,
	play_area : [0,0,0,0]
};
global.next_room = undefined;
playarea_alpha = 0;
bg = 0;
unfade_area = function () {
	new tween(self, "playarea_alpha", 0, 60).run();
	oMaifumi.dest_x = undefined;
}
fade_area = function (callback) {
	new tween(self, "playarea_alpha", 1, 60).set_callback(callback).run();
}
event_user(0);
draw_coins = global.data.coins;
depth = -3000;
cursor_sprite = sCursor;
if (room == rInit) {
	room_goto_next();
}
alarm[1] = 240;