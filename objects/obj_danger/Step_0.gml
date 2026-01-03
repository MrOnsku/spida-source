if(move == true){
	x = lerp(x,tarx,0.8);
	y = lerp(y,tary,0.8);
}

if(destroy == true){
	image_xscale = lerp(image_xscale,tarxscale,0.1);
	image_yscale = image_xscale;
	
	if(image_xscale <= 0){
		instance_destroy();
	}
}