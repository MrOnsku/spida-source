if(os_browser == browser_not_a_browser){
	global.gamescale = 6;
	global.scaled = 0;

	if (global.scaled == 0)
	{
		window_set_size(window_get_width() * global.gamescale, window_get_height() * global.gamescale);
		window_set_position((display_get_width()/2) - (window_get_width()*(global.gamescale/2)), (display_get_height()/2) - (window_get_height()*(global.gamescale/2)));
		global.scaled = 1;
	}
}
display_set_gui_size(room_width,room_height);
room_goto_next();