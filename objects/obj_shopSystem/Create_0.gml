// Shop is Closed 
global.shopOpen = false;
stockGenerated = false;

// Coin Animation
coin_frame = 0;
coin_timer = 0;
coin_speed = 8;

shopCatalog = [
    {
        name: "THE FOOL",
        price: 20,
        sprite: spr_theFool,
		uses: 1,
		type: "consumable",
		unique: false,
		weight: 30,
		removeWhenOwned: true
		//rarity: common
    },
    {
        name: "THE CHARIOT",
        price: 20,
        sprite: spr_theChariot,
		uses: 1,
		type: "consumable",
		unique: false,
		weight: 20,
		removeWhenOwned: false
		//rarity: uncommon
    },
    {
        name: "THE WORLD",
        price: 20,
        sprite: spr_theWorld,
		uses: 1,
		type: "consumable",
		unique: false,
		weight: 10,
		removeWhenOwned: false
		// rarity: common
    },
    {
        name: "THE PRIESTESS",
        price: 20,
        sprite: spr_theHighPriestess,
		uses: 1,
		type: "consumable",
		unique: false,
		weight: 20,
		removeWhenOwned: false
		// rarity: common
    },
    {
        name: "Fortune Wheel",
        price: 20,
        sprite: spr_wheelOfFortune,
		uses: 1,
		type: "consumable",
		unique: false,
		weight: 20,
		removeWhenOwned: false
		// rarity: common
    },
    {
        name: "THE STAR",
        price: 20,
        sprite: spr_theStar,
		uses: 1,
		type: "consumable",
		unique: false,
		weight: 20,
		removeWhenOwned: false
		// rarity: common
    },
    {
        name: "THE MAGICIAN",
        price: 20,
        sprite: spr_theMagician,
		uses: 1,
		type: "consumable",
		unique: false,
		weight: 20,
		removeWhenOwned: false
		// rarity: common
    },
    {
        name: "BOMBS",
        price: 10,
        sprite: spr_bomb,
		uses: 3,
		type: "consumable",
		unique: false,
		weight: 20,
		removeWhenOwned: false
		// rarity : common
    },
	 {
        name: "EXTRA LIFE",
        price: 100,
        sprite: spr_extraLife,
		uses: 1,
		type: "consumable",
		unique: false,
		weight: 5,
		removeWhenOwned: false
		//rarity: rare
    },
	{
        name: "KEY",
        price: 25,
        sprite: spr_key,
		uses: 1,
		type: "consumable",
		unique: false,
		weight: 15,
		removeWhenOwned: false
		//rarity: uncommon
    },
	{
        name: "ENERGY POWER",
        price: 100,
        sprite: spr_energyPower_COLLECT,
		uses: 1,
		type: "collectible",
		unique: false,
		weight: 2,
		removeWhenOwned: true
		// Goes to a collectible NO ACTUAL USAGE
		// Rarity: common but can only have ONE in inventory
    },
	{
        name: "THE REAL CAKE",
        price: 100,
        sprite: spr_cake_COLLECT,
		uses: 1,
		type: "collectible",
		unique: false,
		weight: 1,
		removeWhenOwned: true
		// Goes to a collectible NO ACTUAL USAGE
		// Rarity: very rare but can only have ONE in inventory
    },
	{
        name: "PIZZA",
        price: 100,
        sprite: spr_pizza_COLLECT,
		uses: 1,
		type: "collectible",
		unique: false,
		weight: 15,
		removeWhenOwned: true
		// Goes to a collectible NO ACTUAL USAGE
		// Rarity: uncommon but can only have ONE in inventory
    },
	{
        name: "TAKKO SPICY",
        price: 100,
        sprite: spr_tako_COLLECT,
		uses: 1,
		type: "collectible",
		unique: false,
		weight: 15,
		removeWhenOwned: true
		// Goes to a collectible NO ACTUAL USAGE
		// Rarity: slightly rare but can only have ONE in inventory
    }
];

// Current shop stock.
shopStock = [];

// Currently highlighted item.
selectedItem = 0;

// Number of items to show at once.
shopSize = 3;

generateShopStock();