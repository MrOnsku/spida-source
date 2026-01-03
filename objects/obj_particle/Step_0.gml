if(global.freeze == false){
	speed = mspeed;
	direction = ddirection;
	
	image_xscale -= 0.07;
	image_yscale = image_xscale;

	if(speed <= 0){
		speed = 0;
	}

	if(image_xscale <= 0){
		instance_destroy();
	}
}