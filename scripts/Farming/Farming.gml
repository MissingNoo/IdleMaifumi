// Script assets have changed for v2.3.0 see
// https://help.yoyogames.com/hc/en-us/articles/360005277377 for more information
global.farmplots = {
	
};
global.crops = {
	
};
function Crop(_name, _sprite, _seed, _time, _price, _sellprice) constructor {
	name = _name;
	sprite = _sprite;
	seed = _seed;
	growth_time = _time;
	time = 0;
	stage = 0;
	price = _price;
	sell = _sellprice;
	global.crops[$name] = self;
}

function Soil(id) constructor {
	global.farmplots[$id] = self;
	crop = undefined;
	watered = false;
	static plant = function (cropname) {
		if (!is_undefined(global.crops[$cropname])) {
			crop = variable_clone(global.crops[$cropname]);
			global.data.coins -= crop.price;
		} else {
			show_debug_message($"Crop {cropname} doesn't exist!");
		} 
		return self;
	}
	static water = function () {
		watered = true;
		return self;
	}
	static harvest = function () {
		if (is_undefined(crop) or crop.stage < 2) {
			return false;
		}
		watered = false;
		global.data.coins += crop.sell;
		crop = undefined;
		instance_create_depth(0, 0, oMaifumi.depth - 1, oTalk, {text : "Yum!"});
		return true;
	}
}

new Crop("Cabbage", sCropWorld, sCropSeed, 60 * 5, 5, 8);