/// @argument type Vaild Types: [loop, play, stop, free_all, free, pause, resume, init, initplay, initloop, volume, pitch, pitchtime, loopsfx, loopsfxpitch, loopsfxpitchtime, loopsfxstop, loopsfxvolume]
/// @argument Argument1 [init, initplay, initloop]: filename, [volume, loopsfxvolume]: volume, [pitch, loopsfxpitchtime]: pitch, [pitchtype]: pitch, [loopsfx]: sfx, [other]: none
/// @argument Argument2 [volume, loopsfxvolume, pitchtime, loopsfxpitchtime]: time, [other]: none
function c_mus2(argument0, argument1 = 0, argument2 = 0) { c_cmd("mus", argument0, argument1, argument2, 0); }
