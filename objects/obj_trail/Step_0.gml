if(global.freeze == false){
	image_xscale -= 0.07;
	image_yscale = image_xscale;

	if(image_xscale <= 0){
		instance_destroy();
	}
}
