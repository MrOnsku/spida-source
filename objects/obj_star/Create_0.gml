randomize();

if(room != cutscene){
	flying = false;

	if(flying == false){
		alarm_set(0,irandom_range(2,10));
	}
}
else{
	image_index = irandom_range(0,2);
}