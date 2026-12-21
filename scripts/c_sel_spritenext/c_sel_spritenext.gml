function c_sel_spritenext(actorid, sprite, imageindex = -9999, imagespeed = -9999, autowalk = -1){
	c_sel(actorid)
	c_cmd_x("msgcmd", "sprite", sprite, 0, 0, 0, 0)
	
	if (imageindex != -9999) c_cmd_x("msgcmd", "imageindex", imageindex, 0, 0, 0, 0)
	if (imagespeed != -9999) c_cmd_x("msgcmd", "imagespeed", imagespeed, 0, 0, 0, 0)
	if (autowalk >= 0) c_cmd("msgcmd", "autowalk", autowalk, 0, 0)
}
