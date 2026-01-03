if(global.freeze == false){
	if(instance_exists(obj_spida)){
		move_towards_point(obj_spida.x,obj_spida.y,movespd);
	}
	
	image_angle += 2;

	if(place_meeting(x,y,obj_spida)and(round(obj_spida.totalspd) >= 3)){
		audio_play_sound(snd_enemydamage,1,false);
		instance_create_depth(x,y,depth,obj_flash);
		freezeTime(10);
		instance_destroy();
		global.kills++;
		obj_game.scorerendery = 110;
		repeat(10){
			instance_create_depth(x,y,depth,obj_particle);
		}
	}
	
	if(place_meeting(x,y,obj_spida)and(round(obj_spida.totalspd) < 3)){
		with(obj_spida){
			audio_sound_gain(windsound,0,0);
			instance_destroy();
			audio_play_sound(snd_die,1,false);
			repeat(25){
				instance_create_depth(x,y,depth,obj_particleplayerdie);
			}
		}
	}
}