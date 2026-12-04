var _oldX = x;
var _oldY = y;

// Move
x += moveX;
y += moveY;

// Check if the platform moved into Po
var _player = instance_find(obj_TEST_PLAYER, 0);

if (_player != noone && place_meeting(x, y, obj_TEST_PLAYER))
{
    // Undo the platform's movement if it overlaps Po
    x = _oldX;
    y = _oldY;
}

//Check if its at the starting position
if (goingToStart && point_distance(x, y, startX, startY) < currentSpeed){
	goingToStart = false;
	currentSpeed = 0;
	alarm[0] = waitTime;
}

// Check if its at the ending postion
if (!goingToStart && point_distance(x, y, endX, endY) < currentSpeed){
	goingToStart = true;
	currentSpeed = 0;
	alarm[0] = waitTime;
}
