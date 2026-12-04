if (global.shopOpen) {
    exit;
}

var _count = array_length(global.inventory);

// Nothing to select if inventory is empty.
if (_count <= 0) {
    selectedSlot = 0;
    exit;
}

// Keep selection valid if inventory changes.
selectedSlot = clamp(selectedSlot, 0, _count - 1);

wasdORarrowKeys();

// Navigate left and right.
if (altMove < 0) {
    selectedSlot--;

    if (selectedSlot < 0) {
        selectedSlot = _count - 1;
    }
}

if (altMove > 0) {
    selectedSlot++;

    if (selectedSlot >= _count) {
        selectedSlot = 0;
    }
}

// Use the selected item with Enter.
if (keyboard_check_pressed(vk_enter)) {
	var _item = global.inventory[selectedSlot];

    // Try to use the item.
	var _used = useInventoryItem(_item);

    // Only consume a use if the item worked.
	if (_used) {
		global.inventory[selectedSlot].usesLeft--;

		// Remove item when all uses are gone.
		if (global.inventory[selectedSlot].usesLeft <= 0) {
			array_delete(global.inventory, selectedSlot, 1);

			// Keep selection inside the remaining inventory.
			selectedSlot = clamp( selectedSlot, 0, max(0, array_length(global.inventory) - 1));
        }
    }
}