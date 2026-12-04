/*  ====================================

			INVENTORY

	====================================*/

function useInventoryItem(_item) {
    
    // Assume the item cannot be used until its effect succeeds.
    var _used = false;

    switch (_item.name) {
        
        case "EXTRA LIFE":
            global.livesLeft++;
			show_debug_message(
                "Extra Life used! Lives: " + string(global.livesLeft));
			_used = true;
            break;

        case "BOMBS":
            instance_create_layer(obj_TEST_PLAYER.x, obj_TEST_PLAYER.y - 11,"lyr_player_items", obj_bomb);
			_used = true;
            break;

        case "KEY":
            break;

			
/* ==============================================
				TAROT
	============================================= */
        case "THE FOOL":
            if(!global.hasFool){
				global.hasFool = true;
				_used = true;
				}
            break;

        case "THE CHARIOT":
            obj_TEST_PLAYER.chariotTime += 10;
			_used = true;
            break;

        case "THE WORLD":
            global.worldTimeStopTimer += 5;
			global.worldTimeStop = true;
			_used = true;
            break;

		case "THE PRIESTESS":
			obj_TEST_PLAYER.waterProtectionTime += 30;
			_used = true;
			break;
			
		case "Fortune Wheel":
			obj_TEST_PLAYER.shieldTime += 10;
			_used = true;
			break;
		
		case "THE STAR":
			obj_TEST_PLAYER.starTime += 10;
			_used = true;
			
			
/* ==============================================
				COLLECTIBLES
	============================================= */
	


        case "TAKKO SPICY":
            if (instance_exists(obj_TEST_PLAYER)) {
			var _player = instance_find(obj_TEST_PLAYER, 0);

			// Only heal if the player isn't at full health.
			if (_player.hp < _player.maxHP) {
            _player.hp += 1;

            // Don't let health exceed the maximum.
            _player.hp = min(_player.hp,_player.maxHP);
			}
			}
			if (!global.collectibles[12]) {
                global.collectibles[12] = true;
                global.collectObtained++;
            }
			_used = true;
            break;
			
	        case "PIZZA":
			if (instance_exists(obj_TEST_PLAYER)) {
			var _player = instance_find(obj_TEST_PLAYER, 0);

			// Only heal if the player isn't at full health.
			if (_player.hp < _player.maxHP) {
            _player.hp += 1;

            // Don't let health exceed the maximum.
            _player.hp = min(
                _player.hp,
                _player.maxHP
            );
			}
			}
			if (!global.collectibles[13]) {
                global.collectibles[13] = true;
                global.collectObtained++;
            }
			_used = true;
            break;
			
        case "ENERGY POWER":
            if (instance_exists(obj_TEST_PLAYER)) {
			var _player = instance_find(obj_TEST_PLAYER, 0);

			// Only heal if the player isn't at full health.
			if (_player.hp < _player.maxHP) {
            _player.hp += 3;

            // Don't let health exceed the maximum.
            _player.hp = min(
                _player.hp,
                _player.maxHP
            );
			}
			}
			if (!global.collectibles[14]) {
                global.collectibles[14] = true;
                global.collectObtained++; // i NEED TO FIX THIS oops caps
            }
			_used = true;
            break;

        case "THE REAL CAKE":
            if (instance_exists(obj_TEST_PLAYER)) {
			var _player = instance_find(obj_TEST_PLAYER, 0);

			// Only heal if the player isn't at full health.
			if (_player.hp < _player.maxHP) {
            _player.hp += 3;

            // Don't let health exceed the maximum.
            _player.hp = min(
                _player.hp,
                _player.maxHP
            );
			}
			}
			if (!global.collectibles[15]) {
                global.collectibles[15] = true;
                global.collectObtained++;
            }
			_used = true;
            break;
    }

    return _used;
}