if(room != cutscene){
	if(flying == false){
		x = random_range(0,128);
	}

	if(y <= -24){
		instance_destroy();
	}
}