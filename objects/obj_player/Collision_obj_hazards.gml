if (iFrameTimer <= 0){
	hp--;
	iFrameTimer = iFrameTime;
	image_alpha = 0.5;
	alarm[0] = game_get_speed(gamespeed_fps) * 0.5;
}