if(mouse_check_button_pressed(mb_left)and(clicked == false)){
	audio_sound_gain(global.titlemus,0,2000);
	clicked = true;
	audio_play_sound(snd_click,1,false);
	fadeIn();
}

if(titleintro == true){
	titley = lerp(titley,39,0.07);
	
	if(round(titley) == 39){
		titleintro = false;
	}
}
else{
	timer++;
	
	titley = 39 + 3*sin(timer/28);
}

clicky = lerp(clicky,103,0.07);