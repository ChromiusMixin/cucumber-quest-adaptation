function scr_floweryvoiceclip(arg0){
	if (!variable_global_exists("flowery_txtsnd")) scr_floweryvoiceclip_init()
	
	var flowerysnd = snd_nosound
	var text_char = arg0
	
	for (var i = 0; i < array_length(global.flowery_txtsnd); i++){
		if (text_char != global.flowery_txtsnd[i][0])
			continue
		
		if (text_char == "h")
		{
			var chance = random(1)
			flowerysnd = (chance >= 0.5) ? snd_flowery_voiceclip_get_a_chance_1 : snd_flowery_voiceclip_get_a_chance_2
			
			if (global.lang == "ja") flowerysnd = snd_flowery_voiceclip_get_a_chance_1_ja
			
			break
		}
		else
		{
			flowerysnd = scr_84_get_sound(audio_get_name(global.flowery_txtsnd[i][1]))
						
			break
		}
	}
	
	return flowerysnd;
}

function scr_floweryvoiceclip_init()
{
	if (!variable_global_exists("flowery_txtsnd"))
		global.flowery_txtsnd = []
	
	var _assets = [
		// 0-9
    	snd_flowery_voiceclip_flowery2, //0
    	snd_flowery_voiceclip_sorrytokeepyouwaiting1, //1
    	snd_flowery_voiceclip_heyguys, //2
    	snd_flowery_voiceclip_hey, //3
    	snd_flowery_voiceclip_thatsgreat, //4
    	snd_flowery_voiceclip_wow, //5
    	snd_flowery_voiceclip_yes, //6
    	snd_flowery_voiceclip_nonono, //7
    	snd_flowery_voiceclip_huh, //8
    	snd_flowery_voiceclip_stingus, //9 	
		
		// Alphabet (Upper)
    	snd_flowery_voiceclip_sorrytokeepaladyinwaiting, //A
    	snd_flowery_voiceclip_sorryaboutthatlittleguy, //B
    	snd_flowery_voiceclip_thisguysyourbestfriend, //C
    	snd_flowery_voiceclip_heytherelittleguy, //D
    	snd_flowery_voiceclip_sorrytokeepyouladies, //E
    	snd_flowery_voiceclip_sorryaboutthatguys, //F
    	snd_flowery_voiceclip_itsmeflowery, //G
    	snd_flowery_voiceclip_yourdadsmybestfriend, //H
    	snd_flowery_voiceclip_heyguysithinkifoundaglue, //I 
    	snd_flowery_voiceclip_imsorryonceagainikeptaladyinwaiting, //J
    	snd_flowery_voiceclip_glue, //K
    	snd_flowery_voiceclip_hereicomesanfrandisc, //L
    	snd_flowery_voiceclip_itsme, //M
    	snd_flowery_voiceclip_hey_raly, //N
    	snd_flowery_voiceclip_sorrytokeepyouwaiting2, //O
    	snd_flowery_voiceclip_sorryabouttheguy, //P
    	snd_flowery_voiceclip_flowers_blooms_in_your_heart, //Q
    	snd_flowery_voiceclip_no_way_its_your_children, //R
    	snd_flowery_voiceclip_mysterious_wind, //S
    	snd_flowery_voiceclip_my_king, //T
    	snd_flowery_voiceclip_my_favorite_two, //U
    	snd_flowery_voiceclip_im_falling, //V
    	snd_flowery_voiceclip_hey_boys, //W
    	snd_flowery_voiceclip_grown_like_a_turnip, //X
    	snd_flowery_voiceclip_great_style, //Y
    	snd_flowery_voiceclip_your_dad, //Z
		// Alphabet (Lower)
    	snd_flowery_voiceclip_the_diner, //a
    	snd_flowery_voiceclip_the_boys, //b
    	snd_flowery_voiceclip_calling_for_help, //c
    	snd_flowery_voiceclip_try_my_flavor, //d
    	snd_flowery_voiceclip_goodbye, //e
    	snd_flowery_voiceclip_susie, //f
    	snd_flowery_voiceclip_kris, //g
    	snd_flowery_voiceclip_get_a_chance_1, //h
    	snd_flowery_voiceclip_youre_a_hero, //i
    	snd_flowery_voiceclip_forget_it, //j
    	snd_flowery_voiceclip_my_human, //k
    	snd_flowery_voiceclip_leaf_it_to_me, //l
    	snd_flowery_voiceclip_say_that_again, //m
    	snd_flowery_voiceclip_go_home, //n
    	snd_flowery_voiceclip_smile_again, //o
    	snd_flowery_voiceclip_thats_my_dreams, //p 
    	snd_flowery_voiceclip_dont_you_like_serving_humans, //q
    	snd_flowery_voiceclip_im_only_trying_to_help_you, //r
    	snd_flowery_voiceclip_all_according_to_all_according_to_plant, //s
    	snd_flowery_voiceclip_mostlys, //t
    	snd_flowery_voiceclip_its_so_human, //u
    	snd_flowery_voiceclip_what_a_predictable_creature, //v
    	snd_flowery_voiceclip_its_all_in_a_name, //w
    	snd_flowery_voiceclip_give_to_you, //x
    	snd_flowery_voiceclip_suckle_it_up, //y
	]
	var alphabet_upper = ["A", "B", "C", "D", "E", "F", "G", "H", "I", "J", "K", "L", "M", "N", "O", "P", "Q", "R", "S", "T", "U", "V", "W", "X", "Y", "Z"]
	var alphabet_lower = []
	
	for (var i = 0; i < array_length(alphabet_upper); i++) alphabet_lower[array_length(alphabet_lower)] = string_lower(alphabet_upper[i])
	
	var alphabet = alphabet_upper
	
	for (var i = 0; i < array_length(alphabet_lower); i++) alphabet[array_length(alphabet)] = alphabet_lower[i]
	
	var alphabet_index = 0
	
	for (var i = 0; i < array_length(_assets); i++){
		var text_char = string(i)
		
		if (i > 9){
			text_char = alphabet[alphabet_index]
			alphabet_index += 1
		}
		
		
		
		var sound_asset = _assets[i]
		global.flowery_txtsnd[i][0] = text_char
		global.flowery_txtsnd[i][1] = sound_asset
	}
}

function scr_set_floweryvoicemode(arg0){
	if (global.typer != 88 && global.typer != 96 && global.typer != 86) exit
	
	if (string_pos("\\V", arg0) != 0){
		global.voiceclipmode = 0
		
		if (global.flag[1391] == 1) global.voiceclipmode = 2
		
		if (string_pos("\\v1", arg0) != 0) global.voiceclipmode = 1
	}
	else if (string_pos("\\v1", arg0) != 0){
		global.voiceclipmode = 1
	}else{
		global.voiceclipmode = 2
	}
}
