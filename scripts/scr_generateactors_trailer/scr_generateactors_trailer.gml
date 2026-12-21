function scr_generateactors_trailer(neededactors = [ "kris" ]){
    actor_count = 0;
    actors = {}
    
    for (__jj = 0; __jj < array_length_1d(neededactors); __jj++) {
		var myname = neededactors[__jj]
		switch myname {
			default:
				actor_count++
				var actordat = {}
					
				actordat[$ "actid"] = __jj + 1
				actordat[$ "instance"] = instance_create(0, 0, obj_actor_singlecoloroverlay);
	            scr_actor_setup(actordat[$ "actid"], actordat[$ "instance"], myname);
				with actordat[$ "instance"] {
					sprite_index = dsprite
					scr_depth()
					depth += depthbonus
				}
				
				actors[$ myname] = actordat
			break
		}
    }
}
