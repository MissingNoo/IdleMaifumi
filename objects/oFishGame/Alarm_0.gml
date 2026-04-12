///Got Fish
instance_create_depth(
	oMaifumi.x,
	oMaifumi.y - oMaifumi.sprite_height - (sprite_get_width(sGotFish) / 2),
	oMaifumi.depth,
	oVFX,
	{sprite_index: sGotFish}
);
