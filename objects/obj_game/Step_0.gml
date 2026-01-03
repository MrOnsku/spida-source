if(inited == false){
	window_mouse_set(window_get_width() / 2, window_get_height() / 2);
	instance_create_depth(0,0,depth,obj_camera);
	instance_create_depth(0,0,depth,obj_mouse);
	instance_create_depth(room_width/2,room_height/2,depth,obj_spida);
	inited = true;
}

if(global.freeze == true){
	window_mouse_set(global.mousexBeforeFreeze,global.mouseyBeforeFreeze);
}

if(global.freeze == false){
	if(instance_exists(obj_spida)){
		global.dizzy += obj_spida.totalspd / 1.8;
		global.dizzy -= 0.8;
	}
}

if(global.dizzy < 0){
	global.dizzy = 0;
}

if(global.dizzy > 100){
	global.dizzy = 100;
}

if(enemyspawntime < 5.5){
	enemyspawntime = 5.5;
}

if(global.dizzy >= 100){
	with(obj_spida){
		audio_sound_gain(windsound,0,0);
		instance_destroy();
		audio_play_sound(snd_die,1,false);
		repeat(25){
			instance_create_depth(x,y,depth,obj_particleplayerdie);
		}
	}
}

//spawn enemies
if(global.freeze == false)and(global.alive == true){
	if(enemyspawntimer >= 0){
		enemyspawntimer -= 0.1;
	}
	else{
		do{
			var randspawner = instance_find(obj_enemyspawnpos, irandom(instance_number(obj_enemyspawnpos)) - 1);
		}
		until(randspawner != noone);
		
		with(randspawner){
			creatingenemy = true;
		}
		
		instance_create_depth(randspawner.x,randspawner.y,depth,choose(obj_enemy,obj_enemy2,obj_enemy3));
		enemyspawntime -= 0.4;
		enemyspawntimer = enemyspawntime;
	}
}

if(scorerendery < 119){
	scorerendery = lerp(scorerendery,119,0.1);
}

if(instance_exists(obj_spida)){
	global.alive = true;
}
else{
	global.alive = false;
}

/*
if(mouse_check_button_pressed(mb_left)){
	repeat(10){
		instance_create_depth(mouse_x,mouse_y,depth,obj_particle);
	}
}