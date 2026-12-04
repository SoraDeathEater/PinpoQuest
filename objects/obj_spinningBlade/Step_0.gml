if(instance_exists(obj_TEST_PLAYER)){
	var _distance = point_distance(x, y, obj_TEST_PLAYER.x, obj_TEST_PLAYER.y);
	var _range = 100;
	
	if (_distance <= _range){
		sprite_index = spr_spinningBlade;
	}
	
	else{
		sprite_index = spr_blade;
	}
}