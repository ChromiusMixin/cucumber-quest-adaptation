function scr_set_facing_sprites(arg0) {
	overlayalpha = 1
	overlaycolor = c_red
    _actorname = arg0;
    name = arg0;
    
    if (is_string(_actorname)) {
        if (_actorname == "cucumber")
            name = "cucumber";
        
        if (_actorname == "almond") {
            name = "almond";
        }
        
		if (_actorname == "carrot") {
            name = "carrot";
        }
        
		if (_actorname == "nautilus") {
            name = "nautilus";
        }
        if (_actorname == "cucumber")
        {
            usprite = " "
            rsprite = " "
            dsprite = spr_cucumber_walk_down
            lsprite = " "
        }
        
        if (_actorname == "almond")
        {
            usprite = " "
            rsprite = " "
            dsprite = " "
            lsprite = " "
        }
        
        if (_actorname == "carrot") {
            name = "carrot";
        }
		
        if (_actorname == "carrot") {
            usprite = " "
            rsprite = " "
            dsprite = " "
            lsprite = " "
        }
        
		if (_actorname == "nautilus") {
            name = "nautilus";
        }
		
        if (_actorname == "nautilus") {
            usprite = " "
            rsprite = " "
            dsprite = " "
            lsprite = " "
        }
    }
    else
    {
        usprite = _actorname;
        dsprite = _actorname;
        rsprite = _actorname;
        lsprite = _actorname;
        sprite_index = _actorname;
    }
    
    specialsprite[0] = dsprite;
    specialsprite[1] = rsprite;
    specialsprite[2] = usprite;
    specialsprite[3] = lsprite;
    dtsprite = dsprite;
    rtsprite = rsprite;
    utsprite = usprite;
    ltsprite = lsprite;
}
