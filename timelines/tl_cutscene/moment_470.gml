obj_cutscene_spida.amp = 0;
obj_cutscene_planet.amp = 0;

with(obj_cutscene_planet){
	repeat(80){
		instance_create_depth(x,y,depth+5,obj_particleplayerdie);
	}
	instance_create_depth(x,y-16,depth,obj_cutscene_spida_scared_flying);
	instance_destroy();
}

with(obj_cutscene_spida){
	instance_destroy();
}

audio_play_sound(snd_bigboom,1,false);
audio_play_sound(snd_fall,1,false);