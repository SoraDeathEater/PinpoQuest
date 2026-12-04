
if(instance_exists(obj_TEST_PLAYER)){
	var _distance = point_distance(x, y, obj_TEST_PLAYER.x, obj_TEST_PLAYER.y);
	var _range = -100;
	
	if (_distance >= _range && !hasBullet){
		sprite_index = spr_canon;
		hasBullet = true;
		bulletShot = false;
		
		alarm[0] = game_get_speed(gamespeed_fps) * 5;
		
	}
	if(obj_TEST_PLAYER.y > y && hasBullet && !bulletShot){
			image_index = 0;
			
			instance_create_layer(x, y, "lyr_hazards", obj_bullet);
			
			bulletShot = true;
		}
		
}