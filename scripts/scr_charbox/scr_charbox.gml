function scr_charbox()
{
	mpcolor = #1593FF
    for (c = 0; c < 3; c += 1)
    {
        if (havechar[c] == 1)
        {
            if (c == 0)
                charcolor = hpcolor[0];
            
            if (c == 1)
                charcolor = hpcolor[1];
            
            if (c == 2)
                charcolor = hpcolor[2];
            
            gc = global.charturn;
            xchunk = 0;
            
            if (charpos[c] == 0 && chartotal == 3)
                xchunk = 120;
            
            if (charpos[c] == 1 && chartotal == 3)
                xchunk = 332;
            
            if (charpos[c] == 2 && chartotal == 3)
                xchunk = 544;
            
            if (charpos[c] == 0 && chartotal == 2)
                xchunk = 226;
            
            if (charpos[c] == 1 && chartotal == 2)
                xchunk = 446;
            
            if (charpos[c] == 0 && chartotal == 1)
                xchunk = 332;
            
            if (gc == charpos[c])
            {
                if (global.myfight == 0)
                    scr_selectionmatrix(xx + xchunk, (480 - bp) + yy);
                
                if (mmy[c] > -32)
                    mmy[c] -= 1;
                
                if (mmy[c] > -24)
                    mmy[c] -= 2;
                
                if (mmy[c] > -16)
                    mmy[c] -= 3;
                
                if (mmy[c] > -8)
                    mmy[c] -= 4;
                
                if (mmy[c] < -32)
                    mmy[c] = -32;
            }
            else if (mmy[c] < -14)
            {
                mmy[c] += 7.5;
            }
            else
            {
                mmy[c] = 0;
            }
            
            btc[0] = 0;
            btc[1] = 0;
            btc[2] = 0;
            btc[3] = 0;
            btc[4] = 0;
            
            if (gc == charpos[c])
                btc[global.bmenucoord[0][global.charturn]] = 1;
            
            if (global.fighting == 1)
            {
                spare_glow = 0;
                
                for (sglowi = 0; sglowi < 3; sglowi += 1)
                {
                    if (global.monster[sglowi] == 1 && global.mercymod[sglowi] >= 100)
                        spare_glow = 1;
                }
                
                pacify_glow = 0;
                
                if (c == 2)
                {
                    for (sglowi = 0; sglowi < 3; sglowi += 1)
                    {
                        if (global.monster[sglowi] == 1 && global.monsterstatus[sglowi] == 1 && global.tension >= 40)
                            pacify_glow = 1;
                        
                        if (global.encounterno == 31)
                            pacify_glow = 0;
                    }
                }
                
                draw_sprite(scr_84_get_sprite("spr_btfight"), btc[0], xx + xchunk + 15, (485 - bp) + yy);
				draw_sprite(scr_84_get_sprite("spr_bttech"), btc[1], xx + xchunk + 50, (485 - bp) + yy);                
                draw_sprite(scr_84_get_sprite("spr_btitem"), btc[2], xx + xchunk + 85, (485 - bp) + yy);
                draw_sprite(scr_84_get_sprite("spr_btspare"), btc[3], xx + xchunk + 120, (485 - bp) + yy);
                draw_sprite(scr_84_get_sprite("spr_btdefend"), btc[4], xx + xchunk + 155, (485 - bp) + yy);
                
                if (spare_glow == 1 && gc == charpos[c])
                    draw_sprite_ext(scr_84_get_sprite("spr_btspare"), 2, xx + xchunk + 120, (485 - bp) + yy, 1, 1, 0, c_white, 0.4 + (sin(global.time / 12) * 0.4));
                
                if (pacify_glow == 1 && gc == charpos[c])
                    draw_sprite_ext(scr_84_get_sprite("spr_bttech"), 2, xx + xchunk + 50, (485 - bp) + yy, 1, 1, 0, c_white, 0.4 + (sin(global.time / 12) * 0.4));
            }
            
            if (gc == charpos[c])
                draw_set_color(charcolor);
            else
                draw_set_color(bcolor);
            
            if (global.charselect == charpos[c] || global.charselect == 3)
                draw_set_color(charcolor);
            
            draw_rectangle(xx + xchunk, (480 - bp - 2) + yy + mmy[c], xx + xchunk + 212, (480 - bp) + yy, false);
            draw_set_color(#004CAA);
            draw_rectangle(xx + xchunk + 2, (480 - bp) + yy + mmy[c], xx + xchunk + 210, (480 - bp) + yy + mmy[c] + 33, false);
            b_offset = 480;
            
            if (global.fighting == 0)
                b_offset = 430;
            
            if (global.fighting == 1)
                b_offset = 336;
            
            if (c == 0)
            {
                draw_sprite(spr_head_cucumber, global.faceaction[charpos[c]], xx + 13 + xchunk, bpoff + b_offset - 3 + mmy[c]);
                draw_sprite(spr_bnamecucumber, 0, xx + 51 + xchunk, bpoff + b_offset + 3 + mmy[c]);
            }
            
            if (c == 1)
            {
                draw_sprite(spr_headsusie, global.faceaction[charpos[c]], xx + 13 + xchunk, bpoff + b_offset - 3 + mmy[c]);
                draw_sprite(scr_84_get_sprite("spr_bnamesusie"), 0, xx + 51 + xchunk, bpoff + b_offset + 3 + mmy[c]);
            }
            
            if (c == 2)
            {
                draw_sprite(spr_headralsei, global.faceaction[charpos[c]], xx + 13 + xchunk, bpoff + b_offset - 3 + mmy[c]);
                draw_sprite(scr_84_get_sprite("spr_bnameralsei"), 0, xx + 51 + xchunk, bpoff + b_offset + 3 + mmy[c]);
            }
            
            draw_sprite(spr_hpname, 0, xx + 109 + xchunk, bpoff + b_offset + mmy[c]);
			draw_sprite(spr_mpname, 0, xx + 109 + xchunk, bpoff + b_offset + 12 + mmy[c]);
            draw_set_color(c_white);
            draw_set_font(global.hpfont);
       
			var _myhpdiff = global.hp[c+1] - vishp[c+1];
			var _mympdiff = global.mp[c+1] - vismp[c+1];
			var _myhpch = floor(_myhpdiff*0.08)+sign(_myhpdiff)
			var _mympch = floor(_mympdiff*0.08)+sign(_mympdiff)

			vishp[c+1] += _myhpch
			vismp[c+1] += _mympch
	   
            if ((vishp[c + 1] / global.maxhp[c + 1]) <= 0.25)
                draw_set_color(c_yellow);
            
            if (vishp[c + 1] <= 0)
                draw_set_color(c_red);
            
            draw_set_halign(fa_right);
			draw_set_color(c_maroon);
            draw_rectangle(xx + 128 + xchunk, bpoff + b_offset + 1 + mmy[c], xx + 203 + xchunk, bpoff + b_offset + 6 + mmy[c], false);
			draw_rectangle(xx + 128 + xchunk, bpoff + b_offset + 13 + mmy[c], xx + 203 + xchunk, bpoff + b_offset + 18 + mmy[c], false);
            
            if (vishp[c + 1] > 0 && global.maxhp[c + 1] > 0)
            {
                draw_set_color(charcolor);
                draw_rectangle(xx + 128 + xchunk, bpoff + b_offset + 1 + mmy[c], xx + xchunk + 128 + ceil((vishp[c + 1] / global.maxhp[c + 1]) * 75), bpoff + b_offset + 6 + mmy[c], false);
            }
			
			if (vismp[c + 1] > 0 && global.maxmp[c + 1] > 0)
            {
                draw_set_color(mpcolor);
                draw_rectangle(xx + 128 + xchunk, bpoff + b_offset + 13 + mmy[c], xx + xchunk + 128 + ceil((vismp[c + 1] / global.maxmp[c + 1]) * 75), bpoff + b_offset + 18 + mmy[c], false);
            }
            
			draw_set_color(c_white);			
			scr_84_draw_text_outline(xx + 160 + xchunk, ((bpoff + b_offset) - 6) + mmy[c], string_hash_to_newline(vishp[c + 1]));
            draw_sprite(spr_hpslash, 0, xx + 159 + xchunk, ((bpoff + b_offset) - 8) + mmy[c]);
            scr_84_draw_text_outline(xx + 205 + xchunk, ((bpoff + b_offset) - 6) + mmy[c], string_hash_to_newline(global.maxhp[c + 1]));
			scr_84_draw_text_outline(xx + 160 + xchunk, ((bpoff + b_offset) + 7) + mmy[c], string_hash_to_newline(vismp[c + 1]));
            draw_sprite(spr_hpslash, 0, xx + 159 + xchunk, ((bpoff + b_offset) + 5) + mmy[c]);
            scr_84_draw_text_outline(xx + 205 + xchunk, ((bpoff + b_offset) + 7) + mmy[c], string_hash_to_newline(global.maxmp[c + 1]));
			draw_set_halign(fa_left);
        }
    }
}
