image_xscale -= 0.01;
speed -= 0.01;
image_yscale = image_xscale;

if(speed <= 0){
	speed = 0;
}

if(image_xscale <= 0){
	instance_destroy();
}