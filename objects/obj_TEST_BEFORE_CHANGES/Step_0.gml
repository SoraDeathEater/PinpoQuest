// Player Movement \\
wasdORarrowKeys();

// Tarot \\

tarotEffects();

// Movement Calculation \\
currentSpeed = moveSpeed;

if (chariotTime > 0) {
    currentSpeed += chariotSpeedBonus;
}


// Movement && Ice Sliding
if (onIce || !place_meeting(x, y + 1, obj_collision)
&& !place_meeting(x, y + 1, obj_movingPlatform)
&& iceMomentum != 0)
{
    // Build momentum while pressing a direction
	if (xMove != 0)
	{
    // Changing direction takes extra effort on ice
		if (sign(iceMomentum) != xMove && iceMomentum != 0)
		{
			iceMomentum += xMove * iceAcceleration * 0.25;
		}
		else
		{
			iceMomentum += xMove * iceAcceleration;
		}
	}
    else
    {
        // Slowly lose momentum when no direction is pressed
        if (iceMomentum > 0)
        {
            iceMomentum = max(0, iceMomentum - iceFriction);
        }
        else if (iceMomentum < 0)
        {
            iceMomentum = min(0, iceMomentum + iceFriction);
        }
    }

    iceMomentum = clamp(iceMomentum, -iceMaxSpeed, iceMaxSpeed);
    hSpeed = iceMomentum;
}
else
{
    // Normal movement
    hSpeed = xMove * currentSpeed;
    iceMomentum = hSpeed;
}


 // Gravity \\
if (starTime > 0 && vSpeed > 0) {
    vSpeed += gravityForce * starFallMultiplier;
}
else {
    vSpeed += gravityForce;
}

// Smacking
if(smack){
	instance_create_layer(x + 5 ,y -20 , "lyr_player_items", obj_player_attack);
}


// Player Health 
if(hp == 0 && global.livesLeft >= 1){
	global.livesLeft--;
	hp = 4;
	spawnX = beginSpawnX;
	spawnY = beginSpawnY;
	x = spawnX;
	y = spawnY;
	obj_checkPointSpawn.spawnActive = false;
	obj_checkPointSpawn.sprite_index = spr_flag;
}
if(global.livesLeft <= 0){
	instance_destroy(obj_inventoryHUD);
	instance_destroy(obj_shopSystem);
	room_goto(rm_gameOver);
	global.gameActive = false;
}
	
// Invincibility Frames
if(iFrameTimer > 0){
	iFrameTimer--;
}

if(isHurt == true){
	 player_hurt();
}

// PLATFORM ASSIGNMENT
var groundPlatform = instance_place(x, y + 1, obj_movingPlatform);

if (groundPlatform != noone && vSpeed >= 0) {
    currentPlatform = groundPlatform;
}
else if (!place_meeting(x, y + 1, obj_movingPlatform)) {
    currentPlatform = noone;
}

// Moving Platform \\
player_moving_platform();

// On the Ground
var onGround = 
place_meeting(x, y + 1, obj_collision) 
|| place_meeting(x, y + 1, obj_movingPlatform)
|| currentPlatform != noone;

// ICE DETECTION
var icePlatform = instance_place(x, y + 1, obj_iceBlock);

onIce = (icePlatform != noone) && (vSpeed >= 0);

// Coyote Time Refresh
if (onGround){
	coyoteTimer = coyoteTime;
}
else{
	coyoteTimer--;
}

/*// ONE WAY COLLISION - DEPRICATED \\
var _oneWayCollide = instance_place(x, y + vSpeed, obj_oneWayCollision);

if (_oneWayCollide != noone){
	if (bbox_bottom <= obj_oneWayCollision.bbox_top){
		vSpeed = 0;
	}
}*/
	

// JUMP \\
if (coyoteTimer > 0 && keyboard_check_pressed(vk_space)) {

    // Normal jump, including coyote-time jumps.
    vSpeed = jumpSpeed;
    currentPlatform = noone;
    coyoteTimer = 0;

    if (!audio_is_playing(snd_pinpoJump)) {
        audio_play_sound(snd_pinpoJump, 1, 0);
    }

}
else if (
    global.hasFool
    && !extraJumpUsed
    && coyoteTimer <= 0
    && keyboard_check_pressed(vk_space)
) {

    // The Fool's extra jump.
    vSpeed = jumpSpeed;
    extraJumpUsed = true;

    if (!audio_is_playing(snd_pinpoJump)) {
        audio_play_sound(snd_pinpoJump, 1, 0);
    }
}

// Reset the extra jump when grounded or within coyote time.
if (coyoteTimer > 0) {
    extraJumpUsed = false;
}


// Small Jump
if (keyboard_check_released(vk_space) && vSpeed < 0){
	
	vSpeed *= 0.4;
	if(!audio_is_playing(snd_pinpoJump)){
		audio_play_sound(snd_pinpoJump, 1, 0);
	}
	
}

//	=====================================  \\


/* =====================================
	
	    	HORI/VERT MOVEMENT

	===================================== */

// Horizontal Collision
if (place_meeting( x + hSpeed, y, obj_collision)) 
|| (place_meeting( x + hSpeed, y, obj_movingPlatform)){
	
	while(!place_meeting(x + sign(hSpeed), y, obj_collision) 
	&& !place_meeting(x + sign(hSpeed), y, obj_movingPlatform)){
		x+= sign(hSpeed);
	}
		
	hSpeed = 0;

}

x += hSpeed;



// Vertical Collision
if (place_meeting(x, y + vSpeed, obj_collision)) 
|| (place_meeting(x, y + vSpeed, obj_movingPlatform)){
	
	while(!place_meeting(x, y + sign(vSpeed), obj_collision)) 
	&& (!place_meeting(x, y + sign(vSpeed), obj_movingPlatform)){
		
		y+= sign(vSpeed);
		
	}
	
	vSpeed = 0;
}

y += vSpeed;

//	=====================================  \\