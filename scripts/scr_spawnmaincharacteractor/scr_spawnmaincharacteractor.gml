/// @desc Called by scr_maincharacters_actors Do not call on its own
function scr_spawnmaincharacteractor(myname, actorbaseinstance = noone){
	var hasbaseobject = i_ex(actorbaseinstance)
	if !hasbaseobject actorbaseinstance = new Vector2(0, 0)
	actor_count++
	var nullactordata = {}
					
	nullactordata[$ "actid"] = actor_count
	nullactordata[$ "instance"] = instance_create(actorbaseinstance.x, actorbaseinstance.y, obj_actor);
	
	scr_actor_setup(nullactordata[$ "actid"], nullactordata[$ "instance"], myname);
	if hasbaseobject {
		nullactordata[$ "instance"].sprite_index = actorbaseinstance.sprite_index;
		nullactordata[$ "instance"].depth = actorbaseinstance.depth;
		nullactordata[$ "instance"].facing = scr_get_cardinal_direction((actorbaseinstance.facing[actorbaseinstance.target] * 90) - 90)
		
		with (actorbaseinstance) {
			visible = 0
			depth = nullactordata[$ "instance"].depth
			if !fun && runmove {
				with nullactordata[$ "instance"] {
					sprite_index = variable_struct_get(self, string(facing) + "sprite")
				}
			}
		}
	} else {
		with nullactordata[$ "instance"] {
			sprite_index = dsprite
		}
	}
			
	allactors[$ myname] = nullactordata
			
	var myidentifier = variable_struct_get(_existingactorvariables, myname)
	if !is_undefined(myidentifier) && is_string(myidentifier) {
		variable_struct_set(self, myidentifier, nullactordata[$ "actid"])
		variable_struct_set(self, myidentifier + "_actor", nullactordata[$ "instance"])
	}
	
	return nullactordata[$ "instance"]
}