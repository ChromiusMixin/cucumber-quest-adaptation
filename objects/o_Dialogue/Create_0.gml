/// @description Insert description here
// You can write your code in this editor
x = view_wport[0]/2

image_yscale = 2
image_xscale = 7
ystart = view_get_hport(0)-(sprite_height/2)
y = ystart+400
text = []
progression = 0
array_push(text,"Placeholder Text!")
//array_push(text,"Holding Confirm makes the text go faster, [delay,150]it's kind of important to survive. [delay,150]Damage is never final, [delay,100]keep fighting 'till you drop.")
//array_push(text,"That's all, [delay,200]good luck.")
delay = 2

if instance_exists(OverworldPlayer)
{
OverworldPlayer.Talk = 1
}
Typist = scribble_typist();
BaseSpd = 0.5
Typist.in(BaseSpd,0);
status = Typist.get_state()
textcolor = "[c_white]"
