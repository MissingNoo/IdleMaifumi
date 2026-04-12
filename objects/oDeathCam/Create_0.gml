//gameWindow();
view_enabled = true;
view_visible[0] = true;
wport = 540;
hport = 329;
view_camera[0] = camera_create_view(
	0,
	0,
	wport,
	hport,
	0,
	oDeathCam,
	-1,
	-1,
	infinity,
	infinity
);
tex = surface_create(wport, hport);
view_surface_id[0] = tex;
zoom_level = 1;
//Get the starting view size to be used for interpolation later
default_zoom_width = camera_get_view_width(view_camera[0]);
default_zoom_height = camera_get_view_height(view_camera[0]);
P = oDeathPlayer;
