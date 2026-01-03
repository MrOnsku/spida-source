// Script assets have changed for v2.3.0 see
// https://help.yoyogames.com/hc/en-us/articles/360005277377 for more information
function fadeIn(){
	with(instance_create_depth(0,-128,-99,obj_transition)){
		fadein = true;
		
		if(room == menu){
			menutransition = true;
		}
		
		if(room == cutscene){
			cutscenetransition = true;
		}
	}
}