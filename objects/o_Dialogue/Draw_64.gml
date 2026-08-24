var Width = sprite_width
draw_sprite_ext(sprite_index, image_index, x, y, image_xscale, image_yscale, image_angle, image_blend, image_alpha);
scribble("[8b0][scale,2]*"+string(textcolor)+string(text[progression])).wrap(Width-30).draw(x-sprite_width/2+25,y-sprite_height/2+25,Typist)
y = lerp(y,ystart,0.5)

status = Typist.get_state()


Typist.in(BaseSpd,0)

if status == 1
	{
		if delay != 0
			{
				delay -= 1
			}
	}

if status == 1 && delay == 0
	{
		if keyboard_check_pressed(global.cConfirm)
			{
				if progression != array_length(text)-1
					{
					progression+=1
					}
					else
					{
					if instance_exists(OverworldPlayer)
						{
						OverworldPlayer.Talk = 0
						}
					instance_destroy()
					}
			}
	}