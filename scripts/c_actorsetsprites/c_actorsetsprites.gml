function c_actorsetsprites(actorinstance, usprite = 0, rsprite = 0, dsprite = 0, lsprite = 0) {
    if (usprite != 0) c_var_instance(actorinstance, "usprite", usprite);    
    if (rsprite != 0) c_var_instance(actorinstance, "rsprite", rsprite);    
    if (dsprite != 0) c_var_instance(actorinstance, "dsprite", dsprite);    
    if (lsprite != 0) c_var_instance(actorinstance, "lsprite", lsprite);
}
