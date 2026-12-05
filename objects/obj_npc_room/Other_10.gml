global.msc = 0;
global.typer = 6;
global.fc = 0;
global.fe = 0;
global.interact = 1;
image_speed = 0.1;

global.msg[0] = scr_84_get_lang_string("obj_npc_room_slash_Other_10_gml_11_0");

if (room == room_test_field)
    global.msg[0] = scr_84_get_lang_string("obj_npc_room_slash_Other_10_gml_41_0");

remanimspeed = image_speed;
myinteract = 3;
mydialoguer = instance_create(0, 0, obj_dialoguer);
talked += 1;
