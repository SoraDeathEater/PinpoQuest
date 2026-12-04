/*// Follows the Player
var targetX = obj_player.x - (camWidth / 2);
var targetY = obj_player.y - (camHeight / 1.4);

if(global.gameActive == true){
ONLY USED WHEN TESTING:
// FOLLOWS PLAYER
*/
var targetX = obj_TEST_PLAYER.x - (camWidth / 2);
var targetY = obj_TEST_PLAYER.y - (camHeight / 1.5);


// Keeps the Camera in the Room \\
targetX = clamp(targetX, 0, room_width - camWidth);
targetY = clamp(targetY, 0, room_height - camHeight);

// Assigns Camera's View Position \\
var camX = camera_get_view_x(cam);
var camY = camera_get_view_y(cam);

/*
// Background Parallaxing \\
layer_x(treeLayer, treeStartX + camX * 0.5);
layer_x(mountainLayer, mountainStartX + camX * 0.9);
*/

// Smoother Tracking \\
camX = lerp(camX, targetX, 0.1);
camY = lerp(camY, targetY, 0.1);

// Position of Camera \\
camera_set_view_pos(cam, camX, camY);
