if(drawdizzy == true){
	draw_healthbar(43,2,79,7,(global.dizzy / 100) * 100,c_black,c_white,c_white,0,false,false);
	draw_sprite(spr_dizzy,0,1,1);
}

if(global.alive == true){
	draw_set_halign(fa_left);
	draw_text(1,scorerendery,string(global.kills));
}

//deed
if(global.alive == false){
	draw_set_halign(fa_center);
	draw_sprite(spr_gameover,0,room_width/2,room_height/2);
	draw_sprite(spr_click_to_continue,0,room_width/2,room_height/2+38);
	draw_text(room_width/2,room_height/2+5,string(global.kills));
	
	audio_stop_sound(snd_wind);
	
	if(mouse_check_button_pressed(mb_left)and(clicked == false)){
		fadeIn();
		audio_play_sound(snd_click,1,false);
		clicked = true;
	}
}