/* =====================================

			PLAYER DAMAGE
	
	====================================*/

function player_hurt(){
	if (iFrameTimer <= 0 && shieldTime <= 0 && waterProtectionTime <= 0){
	hp = hp - 1;
	iFrameTimer = iFrameTime;
	image_alpha = 0.5;
	alarm[0] = game_get_speed(gamespeed_fps) * 0.5;
	/*x = spawnX;
	y = spawnY;*/
	if(global.coinsObtained > 0){
		global.coinsObtained--;
		}
	}
}

/* =====================================

			PLAYER HEALTH
	
	====================================*/

function playerHealth(){
if(hp == 0 && global.livesLeft >= 1){
		global.livesLeft--;
		hp = 1;
		/*spawnX = beginSpawnX;
		spawnY = beginSpawnY;*/
		x = spawnX;
		y = spawnY;
		//obj_checkPointSpawn.spawnActive = false;
		//obj_checkPointSpawn.sprite_index = spr_flag;
	}
	if(global.livesLeft <= 0){
		instance_destroy(obj_inventoryHUD);
		instance_destroy(obj_shopSystem);
		room_goto(rm_gameOver);
		global.gameActive = false;
	}
}


