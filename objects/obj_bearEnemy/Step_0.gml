
// Handle The World's time stop
if (global.worldTimeStop) {

    // Save animation speed the first time we freeze.
    if (!timeStopWasActive) {
        savedImageSpeed = image_speed;
        timeStopWasActive = true;
    }

    // Freeze the sprite animation.
    image_speed = 0;

    // Stop the rest of the enemy's Step Event.
    exit;
}
else if (timeStopWasActive) {

    // Restore animation speed when time resumes.
    image_speed = savedImageSpeed;
    timeStopWasActive = false;
}
/// @description Execute Code
x += moveSpeed;

// Gravity
vSpeed = vSpeed + gravityForce;

// Vertical Movement
if (place_meeting(x, y + vSpeed, obj_collision)){
	

		while(!place_meeting(x, y + sign(vSpeed), obj_collision)){
		
		y+= sign(vSpeed);
		
	
	}
	
	vSpeed = 0;
}
 
y += vSpeed;

// Vertical Movement
if (place_meeting(x + hSpeed, y , obj_collision)){
	

		while(!place_meeting(x + hSpeed, y, obj_collision)){
		
		x+= sign(hSpeed);
		
	
	}
	
	hSpeed = 0;
}
 
x += vSpeed;

if(place_meeting(x, y, obj_TEST_PLAYER)){
	
	var _player = instance_place(x, y, obj_TEST_PLAYER);
	
	if(_player.bbox_bottom - _player.vSpeed <= bbox_top){
		moveSpeed = 0;
		sprite_index = spr_bear_dead;
		
		alarm[0] = game_get_speed(gamespeed_fps) * 0.25;
	}

	else{
		if (obj_TEST_PLAYER.iFrameTimer <= 0){
		obj_TEST_PLAYER.hp--;
		obj_TEST_PLAYER.iFrameTimer = obj_TEST_PLAYER.iFrameTime;
		obj_TEST_PLAYER.image_alpha = 0.5;
		obj_TEST_PLAYER.alarm[0] = game_get_speed(gamespeed_fps) * 0.5;
		
		obj_TEST_PLAYER.x -= 15;
		
		if(global.coinsObtained > 0){
			global.coinsObtained--;
			}
		}
	}
}

// Animation

