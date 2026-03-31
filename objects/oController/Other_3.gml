var buffer = buffer_create(0, buffer_grow, 2);
buffer_write(buffer, buffer_string, json_stringify(global.data));
buffer_save(buffer, "savedata");
buffer_delete(buffer);