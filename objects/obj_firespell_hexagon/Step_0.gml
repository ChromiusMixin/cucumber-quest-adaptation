/// @description Animation.
if (con == 1)
{
    direction += (rotspeed * 3);
    image_angle = direction;
    timer++;
    
    if (timer >= 20)
        image_alpha -= 0.05;
    
    if (image_alpha <= 0)
        instance_destroy();
}
