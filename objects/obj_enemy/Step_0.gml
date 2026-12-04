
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

if (currentSpeed > 0) {
    image_xscale = 1;  // Facing right
}
else if (currentSpeed < 0) {
    image_xscale = -1; // Facing left
}