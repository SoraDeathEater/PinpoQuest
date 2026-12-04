// Move
x += moveX;
y += moveY;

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
