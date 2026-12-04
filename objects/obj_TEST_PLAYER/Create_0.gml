// Spawner
/*startSpawnX = obj_beginSpawn.startSpawnX;
startSpawnY = obj_beginSpawn.startSpawnY;

x = startSpawnX;
y = startSpawnY;*/

// SPAWNER
beginSpawnX = beginSpawnID.x;
beginSpawnY = beginSpawnID.y;

spawnX = beginSpawnX;
spawnY = beginSpawnY;

// HEALTH POINTS
hp = 1;
maxHP = 3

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

// Jump Timer
coyoteTimer = 0;
coyoteTime = 6;

// Coins
currentCoins = 0;

isHurt = false;

// Ice movement
iceMomentum = 0;
onIce = false;
iceMomentumActive = false;

// Ice tuning
iceAcceleration = 0.25;
iceFriction = 0.05;
iceMaxSpeed = 3;


/*==================================
			TAROT STUFF
==================================*/

// THE FOOL: Double Jump
extraJumpUsed = false;

// THE CHARIOT: Invinsibility
chariotTime = 0;
chariotSpeedBonus = 4.5;
rainbowActive = false;
rainbowHue = 0;
rainbowSpeed = 3;

currentSpeed = 0;

// THE HIGH PRIESTESS: Fire/Lava resistance
waterProtectionTime = 0;

// WHEEL OF FORTUNE: Temporary Shield
shieldTime = 0;

// THE STAR: Slow Falling
starTime = 0;
starFallMultiplier = 0.2;