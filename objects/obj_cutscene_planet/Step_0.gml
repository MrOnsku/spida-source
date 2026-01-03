if(amp > 0){
	drawx = x + sin(random(628)) * amp;
	drawy = y + cos(random(628)) * amp;
	centerx = x;
	centery = y;
	
	boomtimer--;
	
	if(boomtimer <= 0){
		audio_play_sound(snd_enemydie,1,false);
		xx = x+irandom_range(-16,16);
		yy = y+irandom_range(-16,16);
		repeat(10){
			instance_create_depth(xx,yy,depth+5,obj_particle);
		}
		boomtimer = boomtime + irandom_range(-5,5);
	}
}