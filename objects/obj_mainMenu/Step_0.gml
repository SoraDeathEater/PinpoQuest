wasdORarrowKeys();
index += keyMove;

var _size = array_length(menu_options);
if(index < 0){
	index = _size - 1;
}

if(index >= _size) {
	index = 0;
}

if (keyboard_check_pressed(vk_enter)){
	switch(index){
		case 0: 
			global.gameActive = true;
			if(global.gameActive == true){
				global.livesLeft = 3;
				}
			room_goto(rm_grass1);
			break;
		
		case 1:
			room_goto(rm_collectibles);
			break;
		case 2: 
			room_goto(rm_options);
			break;
		case 3:
			room_goto(rm_credits);
			break;
		case 4:
			game_end();
			break;
	}
}