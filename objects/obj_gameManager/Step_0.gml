if(keyboard_check_pressed(vk_escape)){
	switch(room){
		case(rm_credits):
			room_goto(rm_mainMenu);
			break;
		case(rm_collectibles):
			room_goto(rm_mainMenu);
			break;
		case(rm_options):
			room_goto(rm_mainMenu);
			break;
		/*case(rm_grassLand):
			instance_destroy(obj_inventoryHUD);
			instance_destroy(obj_shopSystem);
			room_goto(rm_mainMenu);
			break;*/
	}
}
if(keyboard_check_pressed(vk_enter)){
	switch(room){
		case(rm_titleScreen):
			room_goto(rm_mainMenu);
			break;
	}
}


/*=============================
		TAROT STEP
===============================*/

// THE WORLD: Freeze Time for a few seconds
if (global.worldTimeStop) {
    global.worldTimeStopTimer -= delta_time / 1000000;

    if (global.worldTimeStopTimer <= 0) {
        global.worldTimeStopTimer = 0;
        global.worldTimeStop = false;
    }
}