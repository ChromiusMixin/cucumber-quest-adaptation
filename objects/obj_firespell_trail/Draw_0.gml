/// @description Drawing it
// You can write your code in this editor
draw_set_alpha(fade)
draw_circle_color(x,y,32*(fade/fadeInit),#e2463a,#e2463a,false)
draw_set_alpha(1)
draw_self()