if (active == 0) {
    _camerax = camerax(camera)
    _cameray = cameray(camera)
    
    if (global.flag[12] == 0) {
		camerax_set(_camerax + shakex, camera)
		cameray_set(_cameray + shakey, camera)
    }
    
    shakesign = -shakesign;
    active = 1;
    alarm[0] = shakespeed;
}
