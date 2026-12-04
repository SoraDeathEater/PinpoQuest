if (distance_to_object(obj_TEST_PLAYER) < 10){
	instance_create_layer(x, y - 10, "lyr_emotes", obj_bubble);
}

if (keyboard_check_pressed(ord("E")))
|| (keyboard_check_pressed(vk_enter)){
        global.shopOpen = true;
		show_debug_message("Shop is Open");
		
}