function scr_floweryactor(spritetypemarker = "flowery_left", positionvec2 = { x: 0, y: 0 }){
	actor_count++
	fl = array_length(global.cinstance) + 1
	fl_actor = instance_create(positionvec2.x, positionvec2.y, obj_actor)
	scr_actor_setup(fl, fl_actor, "flowery")
	
	with (fl_actor) scr_set_facing_sprites(spritetypemarker)
	
	fl_actor.sprite_index = fl_actor.dsprite
	
	if (is_struct(positionvec2))
	{
		if (variable_struct_exists(positionvec2, "sprite_index")) fl_actor.sprite_index = positionvec2.sprite_index
	} else {
		with (positionvec2)
		{
			visible = false
			other.fl_actor.sprite_index = sprite_index
		}
	}
}
