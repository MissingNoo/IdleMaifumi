// Script assets have changed for v2.3.0 see
// https://help.yoyogames.com/hc/en-us/articles/360005277377 for more information
phrases = {
	idle : [
		"FuFu?",
		"67",
		"Six Seven",
		"Burp",
		"Wan",
		"I'm on your ceiling",
        "I'm God's eepyest soldier!"
	],
	watering : [
		"Grow little ones!"
	],
	harvesting : [
		"Yum!"
	],
	planting : [
		"Those should grow just fine!"
	],
	angry : [
		"Fiddlesticks!"
	],
	plant_grew : [
		"Maybe i should check my garden"
	]
}
function talk(msg){
	if (!instance_exists(oMaifumi)) {
		exit;
	}
	instance_create_depth(0, 0, oMaifumi.depth - 1, oTalk, {text : msg});
}

function random_phrase(category) {
	return global.phrases[$category][irandom_range(0, array_length(global.phrases[$category]) - 1)];
}