/* =====================================

			MOVING PLATFORM
	
	====================================*/
	
function player_moving_platform() {
    
    var platform = instance_place(x, y + 1, obj_movingPlatform);
    
    if (platform != noone && vSpeed >= 0) {
        
        currentPlatform = platform;
        
        // Follow horizontal movement
        if (!place_meeting(x + platform.moveX, y, obj_collision)
        && !place_meeting(x + platform.moveX, y, obj_movingPlatform)) {
            x += platform.moveX;
        }
        
        // Follow vertical movement
        if (!place_meeting(x, y + platform.moveY, obj_collision)) {
            y += platform.moveY;
        }
    }
    else {
        currentPlatform = noone;
    }
}

/* =====================================

			ONE WAY PLATFORM
	
	====================================*/