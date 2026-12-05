t += 1;

if (instance_exists(target))
{
    if (t == 1)
    {
        x = target.x;
        y = target.y;
        image_xscale = target.image_xscale;
        image_yscale = target.image_yscale;
        sprite_index = target.sprite_index;
        sw = sprite_width;
        sh = sprite_height;
        herocheck = 0;
        
        if (target.object_index == obj_hero_cucumber)
            herocheck = 1;
        
        if (target.object_index == obj_herosusie)
            herocheck = 1;
        
        if (target.object_index == obj_heroralsei)
            herocheck = 1;
        
        if (herocheck == 1)
        {
            sw = target.mywidth;
            sh = target.myheight;
        }
        
        with (target)
            scr_oflash();
    }
    
    if (t >= 1 && t <= 5)
    {
        for (i = 0; i < 2; i += 1)
        {
            star[starcount] = instance_create(x + random(sw), y + random(sh), obj_marker);
            
            with (star[starcount])
            {
                image_angle = random(360);
                depth = -10;
                image_xscale = 2;
                image_yscale = 2;
                image_alpha = 2;
                image_speed = 0.125;
                hspeed = 1 - random(1);
                vspeed = -1.5 - random(1);
                friction = 0.05;
            }
            
            star[starcount].sprite_index = particlesprite;
            star[starcount].image_blend = particlecolor;
            starcount += 1;
        }
    }
    
    if (t >= 10 && t <= 60)
    {
        for (i = 0; i < starcount; i += 1)
        {
            with (star[i])
            {
                image_angle -= 5;
                image_alpha -= 0.05;
                
                if (image_alpha <= 0)
                    instance_destroy();
            }
        }
        
        if (t >= 60)
            instance_destroy();
    }
}
else
{
    for (i = 0; i < starcount; i += 1)
    {
        with (star[i])
            instance_destroy();
    }
    
    instance_destroy();
}
