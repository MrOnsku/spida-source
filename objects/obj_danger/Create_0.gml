move = false;
tarxscale = 1;
destroy = false;

audio_play_sound(snd_alert,1,false);

alarm_set(0,120);

if(x == -24+4){
	tary = y;
	tarx = 8;
	move = true;
}

if(x == 144+4){
	tary = y;
	tarx = 120;
	move = true;
}

if(y == -24+4){
	tarx = x;
	tary = 16;
	move = true;
}

if(y == 144+4){
	tarx = x;
	tary = 120;
	move = true;
}