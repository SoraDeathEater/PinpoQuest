/* TEMPORARY CHANGE maybe
if (iFrameTimer <= 0 && shieldTime <= 0){
	isHurt = true;
}*/

if (iFrameTimer <= 0 && shieldTime <= 0){
	hp--;
	iFrameTimer = iFrameTime;
	image_alpha = 0.5;
	alarm[0] = game_get_speed(gamespeed_fps) * 0.5;
	x = spawnX;
	y = spawnY;
	if(global.coinsObtained > 0){
		global.coinsObtained--;
	}
}