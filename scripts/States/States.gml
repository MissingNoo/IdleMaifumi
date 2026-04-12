// Script assets have changed for v2.3.0 see
// https://help.yoyogames.com/hc/en-us/articles/360005277377 for more information
function AirState(base, _owner) constructor {
	owner = _owner;
	current_state = base;
	last_state = base;
	states = {};
	static add = function (name, events) {
		var _events = {};
		var _names = struct_get_names(events);
		for (var i = 0; i < array_length(_names); i++) {
			_events[$_names[i]] = method(owner, events[$_names[i]]);
		}
		states[$name] = _events;
	}
	static change = function (name) {
		last_state = current_state;
		current_state = name;
		if (!is_undefined(states[$name][$"enter"])) {
			states[$name].enter();
		}
		if (!is_undefined(states[$name][$"leave"])) {
			states[$name].leave();
		}
	}
	static step = function() {
		states[$current_state].step();
	}
	static draw = function() {
		if (!is_undefined(states[$current_state][$"draw"])) {
			states[$current_state].draw();
		}
		
	}
}