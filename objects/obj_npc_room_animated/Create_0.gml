myinteract = 0;
talked = 0;
image_speed = 0.1;
depthcancel = 0;
image_xscale = 2;
image_yscale = 2;

if (room == room_test_field)
{
    sprite_index = spr_shine;
    
    if (global.time > 14400 || global.flag[10] == 1)
        instance_destroy();
}

if (depthcancel == 0)
    scr_depth();
