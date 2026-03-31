/// Save Data
global.data = variable_clone(basedata);
if (file_exists("savedata")) {
	global.data = json_parse(buffer_read(buffer_load("savedata"), buffer_string));
	if (struct_names_count(basedata) != struct_names_count(global.data)) {
		var names = struct_get_names(basedata);
		for (var i = 0; i < array_length(names); i++) {
			if (global.data[$names[i]] == undefined) {
				global.data[$names[i]] = basedata[$names[i]];
			}
		}
	}
}