function scr_cutscene_master_commands_initialize() {
	command = array_create(CUTSCENEMASTER__PREGENERATEDCUTSCENECOMMANDCOUNT, "terminate")
	command_actor = array_create(CUTSCENEMASTER__PREGENERATEDCUTSCENECOMMANDCOUNT, 99999999)
    command_arg1 = array_create(CUTSCENEMASTER__PREGENERATEDCUTSCENECOMMANDCOUNT, 0);
    command_arg2 = array_create(CUTSCENEMASTER__PREGENERATEDCUTSCENECOMMANDCOUNT, 0);
    command_arg3 = array_create(CUTSCENEMASTER__PREGENERATEDCUTSCENECOMMANDCOUNT, 0);
    command_arg4 = array_create(CUTSCENEMASTER__PREGENERATEDCUTSCENECOMMANDCOUNT, 0);
    command_arg5 = array_create(CUTSCENEMASTER__PREGENERATEDCUTSCENECOMMANDCOUNT, 0);
    command_arg6 = array_create(CUTSCENEMASTER__PREGENERATEDCUTSCENECOMMANDCOUNT, 0);
    
    current_command = 0;
    maximum_command = 1;
}
