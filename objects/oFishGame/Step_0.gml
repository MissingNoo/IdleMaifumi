if (!got_fish) {
	exit;
}
if (alarm_get(1) == -1) {
	alarm[1] = irandom_range(10, 60);
}
var in_area = abs(abs(reelpos) - abs(fishpos)) <= 12;
if (in_area) {
	percent += 0.4;
} else {
	percent -= 0.2;
}
percent = clamp(percent, 0, 100);
reeling = device_mouse_check_button(0, mb_left);
reelforce = lerp(reelforce, reeling ? 4 : 0, 0.1);
reelpos = lerp(reelpos - reelforce, rmin, 0.05);
fishpos = lerp(fishpos, fishlerp, 0.025);
if (percent == 100) {
	instance_destroy();
}
