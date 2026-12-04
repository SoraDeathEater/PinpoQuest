// Initalizing Temporary Variables
var _targetX = endX;
var _targetY = endY;

if (goingToStart){
	_targetX = startX;
	_targetY = startY;
}

// Platform Movement
moveX = sign(_targetX - x) * currentSpeed;
moveY = sign(_targetY - y) * currentSpeed;