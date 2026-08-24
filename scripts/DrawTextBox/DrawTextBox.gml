// Script assets have changed for v2.3.0 see
// https://help.yoyogames.com/hc/en-us/articles/360005277377 for more information
function DrawTextBox(array){
	if !instance_exists(o_Dialogue)
		{
	var TextBox = instance_create_depth(0,0,-9999,o_Dialogue)
	TextBox.text = array
	return TextBox
		}
		else
		{
			for (var i = 0; i < array_length(array); ++i) {
			    array_push(o_Dialogue.text,array[i])
			}
			
		}
}