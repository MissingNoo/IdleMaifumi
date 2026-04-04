final_text = "";
type_speed = 0.3;
image_xscale = 3;
image_yscale = 3;
current_char = 1;
disappear = false;
next = [];
if (instance_number(oTalk) > 1) {
	array_push(oTalk.next, text);
	instance_destroy();
}
