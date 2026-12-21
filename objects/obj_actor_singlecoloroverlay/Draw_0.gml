var offset = 20 + sprite_xoffset + sprite_yoffset
var tempsurf = surface_create(sprite_width + offset, sprite_height + offset)
var _truex = x
var _truey = y
x = offset
y = offset
surface_set_target(tempsurf)
draw_clear_alpha(0, 0)
event_inherited()
surface_reset_target()
x = _truex
y = _truey
draw_surface(tempsurf, x - offset, y - offset)
gpu_set_fog(true, overlaycolor, 0, 1)
draw_surface_ext(tempsurf, x - offset, y - offset, 1, 1, 0, c_white, overlayalpha)
gpu_set_fog(false, c_white, 0, 0)
surface_free(tempsurf)