dtsprite = spr_placeholder;
rtsprite = spr_placeholder;
ltsprite = spr_placeholder;
utsprite = spr_placeholder;
myinteract = 0;
facing = 0;
dfacing = 0;
image_speed = 0;
talked = 0;
ourcase = 0;
image_xscale = 2;
image_yscale = 2;

normalanim = 1;
remanimspeed = 0;
depthbonus = 0;
depthcancel = 0;
scr_npcdir();
y -= sprite_height;

if (depthcancel == 0)
    scr_depth();

depth += depthbonus;
