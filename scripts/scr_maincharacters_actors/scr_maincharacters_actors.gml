function scr_maincharacters_actors(required = []){
    actor_count = -1;
    allactors = {}
    with (obj_mainchara) visible = 0;
    
	_existingactorvariables = {
		"cucumber"	 : "cu",
		"almond"	 : "al",
		"carrot"	 : "ca",
		"nautilus"   : "na",
	}
	
	var _actorspawned = {}
	
    for (__jj = -1; __jj < array_length_1d(global.cinstance); __jj++) {
		var slot = noone
		if __jj < 0 {
			slot = obj_mainchara 
			slot.name = "cucumber"
			slot.target = 0
			slot.facing[slot.target] = global.facing
		} else {
			slot = global.cinstance[__jj]
		}
        if i_ex(slot) {
			var myname = string(slot.name)
			var myactor = scr_spawnmaincharacteractor(myname, slot)
			myactor.spawnedfromparty = true
			_actorspawned[$ myname] = true
        }
    }
	
	show_debug_message(_actorspawned)
	for (var i = 0; i < array_length(required); i++) {
		var myname = string(required[i])
		show_debug_message(myname)
		if !(_actorspawned[$ myname] ?? false) {
			var myactor = scr_spawnmaincharacteractor(myname)			
			_actorspawned[$ myname] = true
			myactor.spawnedfromparty = false
		}
	}
	
}
