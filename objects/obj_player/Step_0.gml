// PLayer Movement
xMove = (keyboard_check(vk_right)) - (keyboard_check(vk_left));

// Invincibility Frames
if(iFrameTimer > 0){
	iFrameTimer--;
}

// Movement Calculation
hSpeed = xMove * moveSpeed;

// Gravity
vSpeed = vSpeed + gravityForce;

var groundPlatform = instance_place(x, y + 1, obj_movingPlatform);

if (groundPlatform != noone){
	currentPlatform = groundPlatform;
}

/* One Way
if(dropTimer > 0){
	dropTimer--;
}
if(keyboard_check(vk_down) && keyboard_check(vk_space)){
	dropThru = true;
	dropTimer = 10;
}
else if (dropTimer <= 0){
	dropThru = false;
}*/


// Moving Platform
player_moving_platform();

// On the Ground
var onGround = 
place_meeting(x, y + 1, obj_collision) 
|| place_meeting(x, y + 1, obj_movingPlatform)
|| currentPlatform != noone;

// Coyote Time Refresh
if (onGround){
	coyoteTimer = coyoteTime;
}
else{
	coyoteTimer--;
}



// Jump
if (coyoteTimer > 0 && (keyboard_check(vk_space))){
	
	vSpeed = jumpSpeed;
	currentPlatform = noone;
	coyoteTimer = 0;
	
}


// Small Jump
if (keyboard_check_released(vk_space) && vSpeed < 0){
	
	vSpeed *= 0.4;
	
}

// Horizontal Movement
if (place_meeting( x + hSpeed, y, obj_collision)) 
|| (place_meeting( x + hSpeed, y, obj_movingPlatform)){
	
	while(!place_meeting(x + sign(hSpeed), y, obj_collision) 
	&& !place_meeting(x + sign(hSpeed), y, obj_movingPlatform)){
		x+= sign(hSpeed);
	}
		
	hSpeed = 0;

}

x += hSpeed;


// Vertical Movement
if (place_meeting(x, y + vSpeed, obj_collision)) 
|| (place_meeting(x, y + vSpeed, obj_movingPlatform)){
	
	while(!place_meeting(x, y + sign(vSpeed), obj_collision)) 
	&& (!place_meeting(x, y + sign(vSpeed), obj_movingPlatform)){
		
		y+= sign(vSpeed);
		
	}
	
	vSpeed = 0;
}

y += vSpeed;

// Player Health
if(hp == 0 && livesLeft >= 1){
	livesLeft--;
	hp = 4;
	x = spawnX;
	y = spawnY;
}
if(livesLeft == 0){
	game_end();
}
	
