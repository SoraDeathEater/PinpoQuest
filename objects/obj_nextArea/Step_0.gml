if(!activated && place_meeting(x, y, obj_TEST_PLAYER)){
	
	activated = true;
	global.coinsObtained += obj_TEST_PLAYER.currentCoins;
	obj_TEST_PLAYER.visible = false;
	obj_TEST_PLAYER.mask_index = -1;
	sprite_index = spr_flag_obtained;
	alarm[0] = game_get_speed(gamespeed_fps);
	audio_play_sound(snd_roomComplete, 1, 0);
	
}