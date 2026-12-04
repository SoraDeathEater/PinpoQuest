/*oneWaySolid = false;*/
if (instance_exists(obj_TEST_PLAYER)){
	if(round(obj_TEST_PLAYER.y + (obj_TEST_PLAYER.sprite_height/2)) > y){
		mask_index = -1;
	}
	else mask_index = spr_oneWay;
}