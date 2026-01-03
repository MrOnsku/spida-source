if(room == menu){
	if(!audio_is_playing(mus_title)){
		global.titlemus = audio_play_sound(mus_title,1,false);
	}
}

if(room == main){
	if(!audio_is_playing(mus_main)){
		global.mainmus = audio_play_sound(mus_main,1,true);
	}
}