/* 1) When PLayer is near by, sprite_index = spr_iceSpikeHolder (only play sprite ONCE)
2) If player is even closer under sprite_index = spr_iceHolderDrop
3) Create the Object obj_iceSpike && sprite_index = spr_iceHolder
4) Repeat after 10 seconds
*/

if(instance_exists(obj_TEST_PLAYER)){
	var _distance = point_distance(x, y, obj_TEST_PLAYER.x, obj_TEST_PLAYER.y);
	var _range = 100;
	
	if (_distance <= _range && !hasSpike && playerLeft){
		sprite_index = spr_iceSpikeHolder;
		image_index = 0;
		
		hasSpike = true;
		spikeFired = false;
		playerLeft = false;
		
		alarm[0] = game_get_speed(gamespeed_fps) * 10;
		
	}
	if(obj_TEST_PLAYER.x > x && hasSpike && !spikeFired){
			sprite_index = spr_iceHolder;
			image_index = 0;
			
			instance_create_layer(x, y, "lyr_hazards", obj_iceSpike);
			
			spikeFired = true;
		}
		
		if( _distance > _range){
			 playerLeft = true;
		}
}