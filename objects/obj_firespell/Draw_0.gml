/// @description Draw anim, damage enemy
timer++;

if (timer == 1)
    snd_play(snd_firespell);

if (timer == 1)
{
    hex[0] = instance_create(x - 25, y - 20, obj_firespell_hexagon);
    hex[0].sprite_index = sprite_index;
}

if (timer == 8)
{
    hex[1] = instance_create(x + 25, y - 20, obj_firespell_hexagon);
    hex[1].sprite_index = sprite_index;
}

if (timer == 14)
{
    hex[2] = instance_create(x, y + 20, obj_firespell_hexagon);
    hex[2].sprite_index = sprite_index;
}

if (timer == 20)
{
    for (i = 0; i < 3; i++)
    {
        with (hex[i])
        {
            for (j = 0; j < 6; j++)
            {
                hexhex[j] = instance_create(x, y, obj_firespell_hexagon);
                hexhex[j].image_xscale = 2;
                hexhex[j].image_yscale = 2;
                hexhex[j].con = 1;
                hexhex[j].direction = 60 * j;
                hexhex[j].speed = 4;
                hexhex[j].friction = 0.05;
            }
        }
    }
}

if (timer == 22)
{
    with (hex[0])
        instance_destroy();
    
    with (hex[1])
        instance_destroy();
    
    with (hex[2])
        instance_destroy();
}

if (timer == 15)
{
    if (global.fighting == 1)
    {
        global.hittarget[star] = 0;		
		scr_damage_enemy(star, damage);     
        
		if (global.monster[star] == 1)
        {
            with (target)
                __of = scr_oflash();
        }
    }
}

if (timer >= 20 && timer <= 60)
{
    draw_set_alpha(2.2 - (timer / 20));
    draw_set_color(c_white);
    d_circle(x, y, 60 - (timer * 3), true);
    d_circle(x, y, 61 - (timer * 3), true);
    d_circle(x, y, 62 - (timer * 3), true);
    draw_set_alpha(1);
}

if (timer == 120)
    instance_destroy();
