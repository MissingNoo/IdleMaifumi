randomise();
reach = 120;
on_left = noone;
on_right = noone;
combo = 0;
image_xscale = 2;
image_yscale = 2;
x = room_width / 2;
wport = 540;
hport = 329;
lerpto = x;
time = 0;
alarm[0] = 60;
txscale = 2;
tyscale = 2;
text_angle = 0;
attack = function (key, inst) {
    if (keyboard_check_pressed(key)) {
    	if (inst != noone) {
            lerpto = inst.x
            if (inst.jump) {
            	inst.x = x + ((reach - abs(x - inst.x)) * (x > inst.x ? 1 : -1) - ((inst.sprite_width / 2) * (x > inst.x ? 1 : -1)));
                inst.jump = false;
            } else {
                //instance_destroy(inst);	
				inst.dead = true;
                combo++;
				txscale += random(1.5);
				tyscale += random(1.5);
				text_angle += random_range(-2, 2);
            }
        } else {
        	lerpto = x + (key == vk_left ? -20 : 20);
            combo = 0;
        }
    }
}
