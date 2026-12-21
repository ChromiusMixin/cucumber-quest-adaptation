function scr_smallface(slot, character, imageindex, horiziontalposition, verticalposition, message){
	scr_smallface_reset(slot)
	global.smsprite[slot] = spr_face_susie_alt
	
	if (is_string(character)) {
		if (character == "kris") global.smsprite[slot] = spr_face_kris
		if (character == "susie_s6") global.smsprite[slot] = spr_face_s6
		if (character == "susie") global.smsprite[slot] = spr_face_susie_alt
		if (character == "ralph") {
			global.smsprite[slot] = spr_face_r_dark
	        if (FL_RalphFaceSpriteMode == 1) global.smsprite[slot] = spr_face_r_hood
	        if (FL_RalphFaceSpriteMode == 2) global.smsprite[slot] = spr_face_r_nohat
		}
		if (character == "noelle") global.smsprite[slot] = spr_face_n_matome
		if (character == "togore") global.smsprite[slot] = spr_face_togore_dark
		if (character == "lancer") global.smsprite[slot] = spr_face_l0
		if (character == "rouxls") global.smsprite[slot] = spr_face_rurus
		if (character == "rudy") global.smsprite[slot] = spr_face_rudy
		if (character == "toriel") global.smsprite[slot] = asset_get_index("spr_face_t" + string(imageindex))
		if (character == "none" || character == "empty") global.smsprite[slot] = spr_empty
	}
	else
	{
		global.smsprite[slot] = character
		
		if (character == 0) global.smsprite[slot] = spr_empty
	}
	
	global.smimage[slot] = imageindex
	
	if (is_string(horiziontalposition))
	{
		if (global.fighting == 1)
		{
			if (horiziontalposition == "left")
				global.smxx[slot] = 60
			
			if (horiziontalposition == "leftmid")
				global.smxx[slot] = 160
			
			if (horiziontalposition == "mid" || horiziontalposition == "middle")
				global.smxx[slot] = 260
			
			if (horiziontalposition == "rightmid")
				global.smxx[slot] = 360
			
			if (horiziontalposition == "right")
				global.smxx[slot] = 460
		}
		else
		{
			if (horiziontalposition == "left")
				global.smxx[slot] = 70
			
			if (horiziontalposition == "leftmid")
				global.smxx[slot] = 160
			
			if (horiziontalposition == "mid" || horiziontalposition == "middle")
				global.smxx[slot] = 260
			
			if (horiziontalposition == "rightmid")
				global.smxx[slot] = 360
			
			if (horiziontalposition == "right")
				global.smxx[slot] = 400
		}
	}
	else
	{
		global.smxx[slot] = horiziontalposition
	}
	
	if (is_string(verticalposition))
	{
		if (global.fighting == 1)
		{
			if (verticalposition == "top")
				global.smyy[slot] = -10
			
			if (verticalposition == "mid" || verticalposition == "middle")
				global.smyy[slot] = 30
			
			if (verticalposition == "bottommid")
				global.smyy[slot] = 45
			
			if (verticalposition == "bottom")
				global.smyy[slot] = 56
			
			if (verticalposition == "bottom" || verticalposition == "bottommid")
			{
				global.smdir[slot] = 90
				global.smspeed[slot] = 4
				global.smalarm[slot] = 10
				global.smyy[slot] += 40
				global.smxx[slot] -= 40
			}
		}
		else
		{
			if (verticalposition == "top")
				global.smyy[slot] = -10
			
			if (verticalposition == "mid" || verticalposition == "middle")
				global.smyy[slot] = 30
			
			if (verticalposition == "bottommid")
				global.smyy[slot] = 50
			
			if (verticalposition == "bottom")
				global.smyy[slot] = 68
			
			if (global.darkzone == 0)
			{
				if (verticalposition == "top")
					global.smyy[slot] = 160
				
				if (verticalposition == "mid" || verticalposition == "middle")
					global.smyy[slot] = 200
				
				if (verticalposition == "bottommid")
					global.smyy[slot] = 240
				
				if (verticalposition == "bottom")
					global.smyy[slot] = 240
			}
		}
	}
	else
	{
		global.smyy[slot] = verticalposition
	}
	
	global.smstring[slot] = message
}

function scr_smallface_reset(slot) {
	global.smalarm[slot] = 5
	global.smyy[slot] = 70
	global.smxx[slot] = 170
	global.smdir[slot] = 180
	global.smspeed[slot] = 10
	global.smtype[slot] = 3
	global.smimage[slot] = global.fe
	global.smimagespeed[slot] = 0
	global.smsprite[slot] = spr_face_s6
	global.smcolor[slot] = c_white
	global.smstring[slot] = stringsetloc("* ... what?", "scr_smallface_reset_slash_scr_smallface_reset_gml_12_0")
}