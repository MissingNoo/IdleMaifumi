// Script assets have changed for v2.3.0 see
// https://help.yoyogames.com/hc/en-us/articles/360005277377 for more information
global.farmplots = {
	
};
global.crops = {
	
};
function Crop(_name, _sprite, _seed, _xp, _time, _price, _sellprice) constructor {
	name = _name;
	sprite = _sprite;
	seed = _seed;
	growth_time = _time;
	time = 0;
	stage = 0;
	price = _price;
	sell = _sellprice;
	xp = _xp;
	global.crops[$name] = self;
}

function Soil(id) constructor {
	global.farmplots[$id] = self;
	crop = undefined;
	watered = false;
	static plant = function (cropname) {
		if (!is_undefined(crop)) {
			return false;
		}
		if (!is_undefined(global.crops[$cropname])) {
			crop = variable_clone(global.crops[$cropname]);
			global.data.coins -= crop.price;
			talk(random_phrase("planting"));
			return true;
		} else {
			talk($"Crop {cropname} doesn't exist!");
			return false;
		} 
	}
	static water = function () {
		if (watered) {
			return self;
		}
		watered = true;
		talk(random_phrase("watering"));
		return self;
	}
	static harvest = function () {
		if (is_undefined(crop) or crop.stage < 2) {
			return false;
		}
		watered = false;
		global.data.coins += crop.sell;
		global.data.xp += crop.xp;
		crop = undefined;
		talk(random_phrase("harvesting"));
		return true;
	}
}

new Crop("Cabbage", sCropWorld, sCropSeed, 10, 60 * 5, 5, 8);