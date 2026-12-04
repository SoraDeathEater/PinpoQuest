
if (!global.shopOpen){
    

     if (!stockGenerated) {
            generateShopStock();
            stockGenerated = true;
        }
    

    exit;
}
// Close the shop with Escape.
if (keyboard_check_pressed(ord("Q"))) {
    global.shopOpen = false;
	show_debug_message("Shop is CLosed");
    exit;
}

// Keybinding
wasdORarrowKeys();

// Navigate the shop.
if (altMove < 0) {
    selectedItem--;

    if (selectedItem < 0) {
        selectedItem = array_length(shopStock) - 1;
    }
}

if (altMove > 0) {
    selectedItem++;

    if (selectedItem >= array_length(shopStock)) {
        selectedItem = 0;
    }
}

// Purchase with Enter.
if (keyboard_check_pressed(vk_enter)) || (keyboard_check_pressed(ord("E"))) && array_length(shopStock) {
    var _item = shopStock[selectedItem];
	
	var _alreadyOwned = false;

	for (var i = 0; i < array_length(global.inventory); i++) {
		if (global.inventory[i].name == _item.name) {
			_alreadyOwned = true;
			break;
		}
	}

	if (_item.unique && _alreadyOwned) {
		show_debug_message("You already own this item!");
	}

    // Only buy if the player can afford it.
	else if (global.coinsObtained >= _item.price || obj_TEST_PLAYER.currentCoins >= _item.price) {
        if(global.coinsObtained >= _item.price){
			global.coinsObtained -= _item.price;
		}
		
		else if(obj_TEST_PLAYER.currentCoins >= _item.price){
			obj_TEST_PLAYER.currentCoins -= _item.price;
		}

        var _foundItem = false;

// Look for this item in the inventory.
	for (var i = 0; i < array_length(global.inventory); i++) {
	   if (global.inventory[i].name == _item.name) {
        
        // A matching item already exists.
			global.inventory[i].usesLeft += _item.uses;
			_foundItem = true;
			break;
		}
	}

// If we didn't find it, create a new inventory slot.
	if (!_foundItem) {
		array_push(global.inventory, {
			name: _item.name,
			sprite: _item.sprite,
			usesLeft: _item.uses,
			type: _item.type,
			unique: _item.unique
		});
	}

        // Remove the item from this shop's stock.
        array_delete(shopStock, selectedItem, 1);

        // Keep selection within the remaining stock.
        selectedItem = clamp(
            selectedItem,
            0,
            max(0, array_length(shopStock) - 1)
        );
		if(array_length(shopStock) == 0){
			global.shopOpen = false;
			// eventually put a "SOLD OUT" spr here and on the fairy
			show_debug_message("Bought everything");
			exit;
			}
    }
}
if (keyboard_check_pressed(ord("E"))) {
    show_debug_message("Shop controller detected E!");
}


// Coin Animation
coin_timer++;

if (coin_timer >= coin_speed) {
    coin_timer = 0;
    coin_frame++;

    if (coin_frame >= sprite_get_number(spr_coinIcon)) {
        coin_frame = 0;
    }
}