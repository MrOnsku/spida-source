tension = 0.01;
dampening = 0.05;
spdx = 0;
spdy = 0;
totalspd = 0;

tarx = x;
tary = y;

if(!audio_is_playing(snd_wind)){
	windsound = audio_play_sound(snd_wind,1,true);
	audio_sound_gain(windsound,0,0);
}