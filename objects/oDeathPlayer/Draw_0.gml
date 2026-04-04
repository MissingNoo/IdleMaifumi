draw_set_colour(on_left ? c_red : c_white);
draw_line_width(x, y - 10, x - reach, y - 10, 2);
draw_set_colour(on_right ? c_red : c_white);
draw_line_width(x, y - 10, x + reach, y - 10, 2);
draw_set_colour(c_white);
draw_rectangle_colour(x - 500, y, x + 500, y + 200, #D4647E, #D4647E, #D4647E, #D4647E, false);
draw_self();
draw_text_colour(x, y, abs(x - lerpto), c_black, c_black, c_black, c_black, 1);
