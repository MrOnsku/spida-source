if(global.freeze == false){
	if(instance_exists(obj_spida)and(state == "movetowards")){
		speed = movespd;
		
		move_towards_point(obj_spida.x,obj_spida.y,movespd);
		
		dist = point_distance(x, y, obj_spida.x, obj_spida.y);
		
		if(dist <= 50){
			state = "charge";
		}
	}
	else if(instance_exists(obj_spida)and(state == "charge")){
		speed = 0;
		
		if(curchargetime == -1){
			curchargetime = chargetime;
		}
		
		if(curchargetime > 0){
			curchargetime--;
			audio_play_sound(snd_blip,1,false);
		}
		
		if(curchargetime == 0){
			audio_play_sound(snd_dash,1,false);
			state = "dash";
			curchargetime = -1;
			speed = 3;
		}
	}
	else if(instance_exists(obj_spida)and(state == "dash")){
		if(speed > 0){
			instance_create_depth(x,y,depth+1,obj_trail);
			speed -= 0.1;
		}
		
		if(speed <= 0){
			state = "movetowards";
		}
	}
	
	if(state == "charge"){
		sprite_index = spr_enemy3_blink;
	}
	else{
		sprite_index = spr_enemy3;
	}
	
	if(nohittime > 0){
		nohittime--;
	}

	if(place_meeting(x,y,obj_spida)and(round(obj_spida.totalspd) >= 3)and(nohittime <= 0)){
		nohittime = 8;
		if(hp > 0){
			hp--;
			audio_play_sound(snd_enemydamage,1,false);
			instance_create_depth(x,y,depth-1,obj_flash);
			freezeTime(10);
			repeat(10){
				instance_create_depth(x,y,depth,obj_particle);
			}
		}
		else{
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