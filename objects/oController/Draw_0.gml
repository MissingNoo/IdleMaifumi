draw_set_alpha(playarea_alpha);
draw_rectangle_colour(global.data.play_area[0], global.data.play_area[1], global.data.play_area[2] + 1, 360, c_black, c_black, c_black, c_black, false);
draw_set_alpha(1);
draw_healthbar(683, 342, 909, 345, (global.data.xp / global.data.need_xp) * 100, #E4A6A7, #FFDAE0, #FFDAE0, 0, true, false);