xx = __view_get(e__VW.XView, 0);
yy = __view_get(e__VW.YView, 0);
siner += 0.25;
siner2 += 0.5;
draw_set_alpha(image_alpha);
draw_set_color(c_black);
draw_rectangle(-10, -10, room_width + 10, room_height + 10, false);
draw_set_alpha(1);

if (destroy == 0)
{
    if (image_alpha <= 1)
        image_alpha += 0.05;
}

if (FL_BattleBackgroundType == 0)
	draw_sprite_ext(bg_crappy_placeholder_battle_bg, 0, xx, yy, 1, 1, 0, image_blend, image_alpha);

if (siner >= 100)
    siner -= 100;

if (siner2 >= 100)
    siner2 -= 100;

if (destroy == 1)
{
    image_alpha -= 0.05;
    
    if (image_alpha <= 0)
        instance_destroy();
}
