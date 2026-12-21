function c_spritenext(sprite, imageindex = -9999, imagespeed = -9999) {
	c_cmd_x("msgcmd", "sprite", sprite, 0, 0, 0, 0)
	
	if (imageindex != -9999) c_cmd_x("msgcmd", "imageindex", imageindex, 0, 0, 0, 0)
	if (imagespeed != -9999) c_cmd_x("msgcmd", "imagespeed", imagespeed, 0, 0, 0, 0)
}
