draw_text(10, 10, $"Combo: {combo}");
draw_set_colour(on_left ? c_red : c_white);
draw_line_width(x, y - 10, x - reach, y - 10, 2);
draw_set_colour(on_right ? c_red : c_white);
draw_line_width(x, y - 10, x + reach, y - 10, 2);
draw_set_colour(c_white);
draw_self();