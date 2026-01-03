// Script assets have changed for v2.3.0 see
// https://help.yoyogames.com/hc/en-us/articles/360005277377 for more information
function freezeTime(freezeFrames){
	global.mousexBeforeFreeze = window_mouse_get_x();
	global.mouseyBeforeFreeze = window_mouse_get_y();
	with(obj_game){
		global.freeze = true;
		alarm_set(0,freezeFrames);
	}
}