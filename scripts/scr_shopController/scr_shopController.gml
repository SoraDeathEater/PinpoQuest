/* =====================================

			SHOP STOCK
	
	====================================*/

function generateShopStock() {
    var _pool = [];

    // Build the eligible pool.
    for (var i = 0; i < array_length(shopCatalog); i++) {
        var _item = shopCatalog[i];
        var _owned = false;

        // Check the player's inventory.
        for (var j = 0;
             j < array_length(global.inventory); j++) {

            if (global.inventory[j].name == _item.name) {
                _owned = true;
                break;
            }
        }

        // Remove certain owned items from future rolls.
        if (_owned && _item.removeWhenOwned) {
            continue;
        }

        array_push(_pool, _item);
    }

    //shopStock = [];

    // Fill up to three slots without duplicates.
    while (array_length(shopStock) < shopSize
        && array_length(_pool) > 0) {

        var _index = pickWeightedIndex(_pool);

        if (_index < 0) {
            break;
        }

        array_push(shopStock, _pool[_index]);

        // Remove this item from the temporary pool.
        // This prevents duplicates within the shop.
        array_delete(_pool, _index, 1);
    }

    selectedItem = 0;
		show_debug_message("----- SHOP STOCK -----");

	for (var i = 0; i < array_length(shopStock); i++) {
		show_debug_message(shopStock[i].name);
	}
}


/* =====================================

	 RARITY/CHANCES TO SHOW IN SHOP
	
	====================================*/

function pickWeightedIndex(_items) {
    var _totalWeight = 0;

    for (var i = 0; i < array_length(_items); i++) {
        _totalWeight += _items[i].weight;
    }

    if (_totalWeight <= 0) {
        return -1;
    }

    var _roll = irandom(_totalWeight - 1);

    for (var i = 0; i < array_length(_items); i++) {
        _roll -= _items[i].weight;

        if (_roll < 0) {
            return i;
        }
    }

    return -1;
}