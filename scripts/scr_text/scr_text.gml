function scr_text(arg0)
{
    switch (arg0)
    {
        case 0:
            break;
        
        case 10:
            global.choicemsg[1] = scr_84_get_lang_string("scr_text_slash_scr_text_gml_7_0");
            global.choicemsg[0] = scr_84_get_lang_string("scr_text_slash_scr_text_gml_8_0");
            global.choicemsg[2] = " ";
            global.choicemsg[3] = " ";
            global.msg[0] = scr_84_get_lang_string("scr_text_slash_scr_text_gml_11_0");
            global.msg[1] = scr_84_get_lang_string("scr_text_slash_scr_text_gml_12_0");
            global.msg[2] = scr_84_get_lang_string("scr_text_slash_scr_text_gml_13_0");
            break;
        
        case 11:
            if (global.choice == 0)
            {
                global.msg[0] = scr_84_get_lang_string("scr_text_slash_scr_text_gml_19_0");
            }
            else
            {
                global.msg[0] = scr_84_get_lang_string("scr_text_slash_scr_text_gml_23_0");
                global.msg[1] = scr_84_get_lang_string("scr_text_slash_scr_text_gml_24_0");
                global.msg[2] = scr_84_get_lang_string("scr_text_slash_scr_text_gml_25_0");
                script_execute(scr_litemshift, global.menucoord[1], 0);
                
                for (i = 0; i < 12; i += 1)
                {
                    global.item[i] = 0;
                    global.weapon[i] = 0;
                    global.armor[i] = 0;
                }
            }
            
            break;

        default:
            break;
    }
}
