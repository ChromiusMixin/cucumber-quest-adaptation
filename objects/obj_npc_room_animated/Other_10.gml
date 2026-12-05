global.msc = 0;
global.typer = 6;
global.fc = 0;
global.fe = 0;
global.interact = 1;
global.msg[0] = scr_84_get_lang_string("obj_npc_room_animated_slash_Other_10_gml_8_0");

if (room == room_test_field)
{
    global.msg[0] = scr_84_get_lang_string("obj_npc_room_animated_slash_Other_10_gml_12_0");
    global.msg[1] = scr_84_get_lang_string("obj_npc_room_animated_slash_Other_10_gml_13_0");
    global.msg[2] = scr_84_get_lang_string("obj_npc_room_animated_slash_Other_10_gml_14_0") + scr_get_input_name(6) + scr_84_get_lang_string("obj_npc_room_animated_slash_Other_10_gml_14_1");
    global.writersnd[0] = snd_item;
    global.writersnd[8] = snd_great_shine;
    
    if (global.flag[10] == 1)
        global.msg[0] = scr_84_get_lang_string("obj_npc_room_animated_slash_Other_10_gml_20_0");
    
    with (obj_npc_room_animated)
        visible = 0;
    
    global.flag[10] = 1;
}

myinteract = 3;
mydialoguer = instance_create(0, 0, obj_dialoguer);
talked += 1;
