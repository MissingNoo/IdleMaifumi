// Script assets have changed for v2.3.0 see
// https://help.yoyogames.com/hc/en-us/articles/360005277377 for more information
function load_save(filename, basedata = undefined){
	if (basedata != undefined) {
		var _data = variable_clone(basedata);
		if (file_exists(filename)) {
			_data = json_parse(buffer_read(buffer_load(filename), buffer_string));
			if (struct_names_count(basedata) != struct_names_count(_data)) {
				var names = struct_get_names(basedata);
				for (var i = 0; i < array_length(names); i++) {
					if (_data[$names[i]] == undefined) {
						_data[$names[i]] = basedata[$names[i]];
					}
				}
			}
		}
		return _data;
	} else {
		if (file_exists(filename)) {
			return json_parse(buffer_read(buffer_load(filename), buffer_string));
		} else {
			return {};
		}
	}
	
}

function save_data(variable, filename) {
	var buffer = buffer_create(0, buffer_grow, 2);
	buffer_write(buffer, buffer_string, json_stringify(variable));
	buffer_save(buffer, filename);
	buffer_delete(buffer);
}