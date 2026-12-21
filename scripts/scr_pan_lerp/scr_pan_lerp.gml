function scr_pan_lerp(x, y, time) {
    panner = instance_create(x, y, obj_panner);
    panner.panmax = time;
    panner.type = 1;
}
