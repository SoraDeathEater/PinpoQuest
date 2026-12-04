// Keybinding / Mapping
global.gameActive = false;
global.arrowKeys = false;
global.WASDKeys = true;


// Chest
global.collectibles = array_create(22, false);

// Key and Lock
global.hasKey = false;

// Inventory
global.inventory = [];

// Shop
randomise();

/*==================================
		OPTIONS Variables
==================================*/
if (!variable_global_exists("musicVolume")) {
    global.musicVolume = 0.7; // 70%
}

if (!variable_global_exists("fullscreen")) {
    global.fullscreen = false;
}

if (!variable_global_exists("WASDKeys")) {
    global.WASDKeys = true;
    global.arrowKeys = false;
}


/*==================================
		TAROT Variables
==================================*/
// THE FOOL: Double Jump
global.hasFool = false;

// The WORLD
global.worldTimeStop = false;
global.worldTimeStopTimer = 0;