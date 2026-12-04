if (collectible_ID >= 0 && collectible_ID < array_length(global.collectibles)){
   if (global.collectibles[collectible_ID]){
		instance_create_layer(x, y, "lyr_collect", collectibleObject);
		
	}
	else{
		instance_create_layer(x, y, "lyr_collect", unobtainedVersion);
	}
}
else{
    show_debug_message("Invalid collectible_ID: " + string(collectible_ID));
}