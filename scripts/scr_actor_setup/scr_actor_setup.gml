/// @desc Setups an Actor for the Cutscene System
/// @arg ActorIndex The CutsceneActorID for the Actor
/// @arg ActorInstance The Instance that is the Actor
/// @arg ActorName The Name of the Actor
function scr_actor_setup(argument0, argument1, argument2) {
    _actorid = argument0;
    _actorinstance = argument1;
    _actorname = argument2;
    obj_cutscene_master.actor_id[_actorid] = _actorinstance;
    obj_cutscene_master.actor_name[_actorid] = _actorname;
    with (_actorinstance) {
        number = argument0;
        scr_set_facing_sprites(argument2);
    }
}
