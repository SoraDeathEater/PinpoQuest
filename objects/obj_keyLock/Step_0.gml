/// obj_keyLock - Step Event

canInteract = false;

var _player = instance_nearest(x, y, obj_TEST_PLAYER);

if (_player != noone) {
    var _distance = point_distance(x, y, _player.x, _player.y);

    if (_distance <= interactionRange) {
        canInteract = true;

        if (keyboard_check_pressed(vk_enter)) {

            // Find a Key in the inventory.
            var _keyIndex = -1;

            for (var i = 0; i < array_length(global.inventory); i++) {
                if (global.inventory[i].name == "KEY") {
                    _keyIndex = i;
                    break;
                }
            }

            // Only proceed if the player has a Key.
            if (_keyIndex != -1) {

                // Find the wall belonging to this lock.
                var _wall = noone;

                for (var j = 0; j < instance_number(obj_lockedWall); j++) {
                    var _candidate = instance_find(obj_lockedWall, j);

                    if (_candidate.lockID == lockID) {
                        _wall = _candidate;
                        break;
                    }
                }

                // Unlock only if the matching wall exists.
                if (_wall != noone) {

                    // Consume one use of the Key.
                    if (global.inventory[_keyIndex].usesLeft > 1) {
                        global.inventory[_keyIndex].usesLeft--;
                    }
                    else {
                        array_delete(global.inventory, _keyIndex, 1);
                    }

                    // Destroy this wall and this lock.
                    with (_wall) {
                        instance_destroy();
                    }

                    instance_destroy();
                }
            }
        }
    }
}