function pal_swap_draw_palette(arg0, arg1, arg2, arg3)
{
    draw_sprite_part(arg0, 0, floor(arg1), 0, 1, sprite_get_height(arg0), arg2, arg3);
}