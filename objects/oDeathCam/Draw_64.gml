draw_sprite_stretched(sBG_bg, 0, 0, 0, display_get_gui_width(), display_get_gui_height());
if (surface_exists(tex)) {
	draw_surface(tex, 84, 31);
}
draw_set_valign(fa_bottom);
draw_set_halign(fa_right);
draw_text_transformed(
	612,
	360,
	$"{oDeathPlayer.time / 100}, K:{oDeathPlayer.kills}, {oDeathPlayer.combo}x",
	oDeathPlayer.txscale,
	oDeathPlayer.tyscale,
	oDeathPlayer.text_angle
);
draw_set_valign(fa_top);
draw_set_halign(fa_left);
