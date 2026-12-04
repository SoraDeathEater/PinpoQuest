totalCoins = obj_TEST_PLAYER.currentCoins + global.coinsObtained;
/// obj_shopController - Draw GUI Event

if (!global.shopOpen) {
    exit;
}

var _guiWidth = display_get_gui_width();
var _guiHeight = display_get_gui_height();

// Dark transparent overlay.
draw_set_alpha(0.7);
draw_set_color(c_black);
draw_rectangle(0, 0, _guiWidth, _guiHeight, false);
draw_set_alpha(1);

draw_sprite_stretched(spr_shopBack, 0, x + 165, y + 50, _guiWidth - 350, _guiHeight - 150);

// Shop title and money.
draw_set_color(c_white);
draw_set_halign(fa_center);
draw_set_valign(fa_middle);

draw_set_colour(c_yellow);
draw_sprite_ext(spr_coinIcon, coin_frame, 620, 140, 3, 3, 0, c_white, 1);
draw_set_font(fnt_otherPixels);
draw_text( _guiWidth / 2 + 38, 137, ":" + string(totalCoins));
draw_set_font(fnt_pixel);


/* =================================
		Drawing Shop Inventory
   =================================*/
   
// Initialize
var _count = array_length(shopStock);
var _slotW = 150;
var _slotH = 160;
var _gap = 1;

// Process
var _totalW = _count * _slotW + max(0, _count - 1);// * _gap;

var _startX = (_guiWidth - _totalW) / 2;
var _slotY = (_guiHeight - _slotH) / 2 - 50;

for (var i = 0; i < _count; i++) { var _x = _startX + i * (_slotW + _gap);
		// Initialize
	var _item = shopStock[i];
	var _isTarot =
    _item.name == "THE FOOL"
    || _item.name == "THE CHARIOT"
    || _item.name == "THE WORLD"
    || _item.name == "THE PRIESTESS"
    || _item.name == "FORTUNE WHEEL"
    || _item.name == "THE STAR"
    || _item.name == "THE MAGICIAN";
	
	var _bombs = _item.name == "BOMBS";
	var _key = _item.name == "KEY";
	
	var _itemWords = string_split(_item.name, " ");
	
	var _textX = _x + _slotW / 2;
	var _textY = _slotY + 100;
		
	var _sprWidth = _slotW - 55;
	var _sprHeight = _slotH - 55;
	
	var _priceY = _slotY + 120;
    var _priceText = string(_item.price) + " Coins";
		
	draw_set_font(fnt_shopFont);
	draw_set_halign(fa_center);
	draw_set_valign(fa_top);
		
		
		
	// Slot Background
	draw_sprite_stretched(spr_shopSelectBack, 0, _x + _slotW - 150, _slotY - 30, _slotW, _slotH + 50);
   var _scale = 1.15;
   
	 // The Selected slot
    if (i == selectedItem) {
		if(!_bombs){
		draw_sprite_stretched(spr_shopSelect, 0, _x, _slotY -30, _slotW, _slotH + 50);
		draw_sprite_ext(_item.sprite, 0, _x + _slotW / 2, _slotY + 55, _scale, _scale, 0, c_white, 1);
		}
		else{
		_scale = 4.15;
		draw_sprite_stretched(spr_shopSelect, 0, _x, _slotY -30, _slotW, _slotH + 50);
		draw_sprite_ext(_item.sprite, 0, _x + _slotW / 2, _slotY + 55, _scale, _scale, 0, c_white, 1);
		}
		
		// text
		
		draw_set_font(fnt_shopFont_BIGGER);
		draw_set_color(c_navy);
		var _wordY = _textY - 20;
		var _wordGap = 23;
		
		
			for (var j = 0; j < array_length(_itemWords); j++) {
				draw_text_transformed(_textX, _wordY + (j * _wordGap) -160 , _itemWords[j], 0.75, 0.75, 0);
			}
		
		
		draw_set_color(c_white);
		draw_text_transformed(_textX, _priceY - 10, _priceText, 0.75, 0.75, 0);
		draw_set_font(fnt_shopFont);
		
		
	}
		else { // If NOT selected
         // Item's sprite
		 if(!_bombs){
		 draw_sprite(_item.sprite, 0, _x + _slotW / 2, _slotY + 55);
		 draw_set_color(c_black);
		 }
		 else{
		_scale = 3.15;
		draw_sprite_ext(_item.sprite, 0, _x + _slotW / 2, _slotY + 55, _scale, _scale, 0, c_white, 1);
		}
		
		
		// Text
			draw_set_color(c_teal);
			var _wordY = _textY - 15;
			var _wordGap = 14;

			for (var j = 0; j < array_length(_itemWords); j++) {
				draw_text(_textX, _wordY + (j * _wordGap) - 160, _itemWords[j]);
			}
		

    // Draw price with black outline

    draw_set_color(c_black);
    draw_text(_textX - 1, _priceY, _priceText);
    draw_text(_textX + 1, _priceY, _priceText);
    draw_text(_textX, _priceY - 1, _priceText);
    draw_text(_textX, _priceY + 1, _priceText);

    draw_set_color(c_white);
    draw_text(_textX, _priceY, _priceText);
		}
		

}


// Control Tutorial
draw_set_color(c_black);
draw_set_font(fnt_otherPixels);
draw_set_halign(fa_center);

// First line outline
draw_text(_guiWidth / 2 - 1, _slotY + _slotH + 23, "W / S or Arrows: Select");
draw_text(_guiWidth / 2 + 1, _slotY + _slotH + 23, "W / S or Arrows: Select");
draw_text(_guiWidth / 2, _slotY + _slotH + 22, "W / S or Arrows: Select");
draw_text(_guiWidth / 2, _slotY + _slotH + 24, "W / S or Arrows: Select");

// Second line outline
draw_text(_guiWidth / 2 - 11, _slotY + _slotH + 67, "Enter: Buy    Q: Close");
draw_text(_guiWidth / 2 - 9, _slotY + _slotH + 67, "Enter: Buy    Q: Close");
draw_text(_guiWidth / 2 - 10, _slotY + _slotH + 66, "Enter: Buy    Q: Close");
draw_text(_guiWidth / 2 - 10, _slotY + _slotH + 68, "Enter: Buy    Q: Close");

// Actual white text
draw_set_color(c_white);
draw_text(_guiWidth / 2, _slotY + _slotH + 23, "W / S or Arrows: Select");
draw_text(_guiWidth / 2 - 10, _slotY + _slotH + 67, "Enter: Buy    Q: Close");

// Restore drawing settings.
draw_set_halign(fa_left);
draw_set_valign(fa_top);
draw_set_color(c_white);
draw_set_alpha(1);
draw_set_font(fnt_pixel)