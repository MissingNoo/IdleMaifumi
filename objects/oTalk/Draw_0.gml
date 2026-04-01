var _x = x;
var _y = y - oMaifumi.sprite_height - 32;
draw_set_alpha(image_alpha);
draw_sprite_stretched(sprite_index, image_index, _x, _y, string_width(final_text) + 8, 64);
draw_set_colour(c_black);
draw_text(_x + 4, _y + 4, final_text);
draw_set_colour(c_white);
draw_set_alpha(1);