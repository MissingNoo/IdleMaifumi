randomise();
reach = 120;
on_left = noone;
on_right = noone;
combo = 0;
image_xscale = 1;
image_yscale = 1;
x = room_width / 2;
lerpto = x;
alarm[0] = 60;
attack = function (key, inst) {
    if (keyboard_check_pressed(key)) {
    	if (inst != noone) {
            lerpto = inst.x
            if (inst.jump) {
            	inst.x = x + ((reach - abs(x - inst.x)) * (x > inst.x ? 1 : -1));
                inst.jump = false;
            } else {
                instance_destroy(inst);	
                combo++;
            }
        } else {
        	lerpto = x + (key == vk_left ? -20 : 20);
            combo = 0;
        }
    }
}