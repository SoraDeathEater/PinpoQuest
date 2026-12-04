// Spawner
if(instance_exists(obj_beginSpawn)){

	spawnX = obj_beginSpawn.x;
	spawnY = obj_beginSpawn.y;

}
x = spawnX;
y = spawnY;

// LIVES
hp = 4;
livesLeft = 3;

// Invinsibility Frames
iFrameTime = game_get_speed(gamespeed_fps);
iFrameTimer = 0;

// Movement Speeds
moveSpeed = 2;
jumpSpeed = -6;

// Moving Player
xMove = 0;
yMove = 0;

// Horizontal & Vertical Movement
hSpeed = 0; 
vSpeed = 0;

// Moving Platform Check
currentPlatform = noone;

/* One Way Collision Check
dropThru = false;
dropTimer = 0;*/

// Gravity
gravityForce = 0.3;

// Coyote Timer
coyoteTimer = 0;
coyoteTime = 6;
