if(fadein == true){
	y = lerp(y,0,0.1);
	
	if(menutransition == false)and(cutscenetransition == false){
		if(round(y) = 0){
			room_restart();
			fadein = false;
		}
	}
	
	if(menutransition == true){
		if(round(y) = 0){
			room_goto(cutscene);
			fadein = false;
		}
	}
	
	if(cutscenetransition == true){
		if(round(y) = 0){
			room_goto(main);
			fadein = false;
		}
	}
}

if(fadein == false){
	y = lerp(y,128,0.1);
}

if(y >= 128){
	instance_destroy();
}