if (!is_undefined(soil.crop) and soil.crop.stage >= 2) {
	show_message_async($"Harvested {soil.crop.name}");
	soil.harvest();
}