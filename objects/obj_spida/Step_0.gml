if(global.freeze == false){
	tarx = obj_mouse.x;
	tary = obj_mouse.y;

	var displacementx = (tarx - x);
	spdx += (tension * displacementx) - (dampening * spdx);
	x += spdx;

	var displacementy = (tary - y);
	spdy += (tension * displacementy) - (dampening * spdy);
	y += spdy;
	
	totalspd = point_distance(0,0,spdx,spdy);
	
	image_angle = spdx*10;
	
	audio_sound_gain(windsound,totalspd/10,0);
}

if(round(totalspd) >= 3){
	sprite_index = spr_spidaflash;
	instance_create_depth(x,y,depth+1,obj_trail);
}
else{
	sprite_index = spr_spida;
}