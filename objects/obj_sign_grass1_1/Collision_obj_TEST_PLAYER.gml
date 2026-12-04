if(signActive == false){
	switch(signID)
	{
		case signOne:
			instance_create_layer(x + 0, y + -10, "lyr_emotes", obj_GO);
			signActive = true;
			alarm_set(0, 60);
			break;
			
			case signTwo:
			signActive = true;
			signUsed = true;
			alarm_set(0, 60);
			break;
	}
}