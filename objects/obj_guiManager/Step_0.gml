switch(room){
	case(rm_gameOver):
		wasdORarrowKeys();
		index += keyMove;

		var _size = array_length(gameOver_options);
		if(index < 0){
			index = _size - 1;
		}

		if(index >= _size) {
			index = 0;
		}
		if (keyboard_check_pressed(vk_enter)){
			switch(index){
				case 0: 
					room_goto(rm_mainMenu);
				break;
		
				case 1:
					game_end();
					break;
			}
		}
		
		break;

}