var _list = ds_list_create();

collision_circle_list(x, y, explosionRadius, obj_enemy, true, true, _list, false);
collision_circle_list(x, y, explosionRadius, obj_TEST_PLAYER, true, true, _list, false);
collision_circle_list(x, y, explosionRadius, obj_bombBreakable, true, true, _list, false);

// Destroy every breakable object found.
for (var i = 0; i < ds_list_size(_list); i++) {
    var _target = _list[| i];

    if (instance_exists(_target)) {
           if (_target.object_index == obj_TEST_PLAYER) {
            _target.hp -= 2;
			obj_TEST_PLAYER.isHurt = true;
			}
        // Otherwise, destroy the enemy.
			else {
				with (_target) {
					instance_destroy();
				}
			}
	}
        
}

ds_list_destroy(_list);

// Remove the bomb after the explosion.
instance_create_layer(x, y, "lyr_hazards", obj_BOOM);
instance_destroy();
