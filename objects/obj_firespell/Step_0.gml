/// @description Making it move
if instance_exists(target)
{
				
	_x = global.monsterx[target.myself]
	_y = global.monstery[target.myself]
				
}

direction = point_direction(x,y,_x,_y)
image_angle = direction

if effect = false
{
	sprite_index = spr_firespell_cast
	if place_meeting(x,y,target) and effect = false
	{
		x = _x
		y = _y
		speed = 0
		effect = true
	}
}

if effect = true
	sprite_index = spr_firespell_cast