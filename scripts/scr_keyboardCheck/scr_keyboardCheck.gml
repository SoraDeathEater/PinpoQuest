function wasdORarrowKeys(){
	if(global.WASDKeys == true){
		keyMove = keyboard_check_pressed(ord("S")) - keyboard_check_pressed(ord("W"));
		altMove =  (keyboard_check_pressed(ord("W"))) - (keyboard_check_pressed(ord("S")));
		xMove = (keyboard_check(ord("D"))) - (keyboard_check(ord("A")));
		smack = keyboard_check_pressed(ord("S"));
		
		}

	if(global.arrowKeys == true){
		keyMove = keyboard_check_pressed(vk_down) - keyboard_check_pressed(vk_up);
		altMove = keyboard_check_pressed(vk_up) - keyboard_check_pressed(vk_down);
		xMove = (keyboard_check(vk_right)) - (keyboard_check(vk_left));
		smack = keyboard_check_pressed(vk_down);
	}
}



function bothKeys(){
	keyMove = keyboard_check_pressed(ord("S")) - keyboard_check_pressed(ord("W")) 
	|| keyboard_check_pressed(vk_down) - keyboard_check_pressed(vk_up);
}