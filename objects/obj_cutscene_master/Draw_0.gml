if (global.debug == 1)
{
    oldcol = draw_get_color()
	draw_set_font(fnt_main);
    draw_set_color(c_red)
    draw_text(__view_get(e__VW.XView, 0), __view_get(e__VW.YView, 0) + 30, (("Cutscene command #" + string(current_command) + " of ") + string(maximum_command)))
    draw_set_color(oldcol)
}