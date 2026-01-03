if(room != cutscene){
	alarm_set(0,irandom_range(2,10));

	with(instance_create_depth(x,y,99,obj_star)){
		flying = true;
		image_index = irandom_range(0,3);
		direction = 90;
		speed = irandom_range(6,13);
		image_speed = 0;
	}
}