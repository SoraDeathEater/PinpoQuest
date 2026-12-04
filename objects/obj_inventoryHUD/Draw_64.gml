draw_set_halign(fa_center);
draw_set_valign(fa_middle);
draw_set_color(c_white);

var _guiWidth = display_get_gui_width();
var _guiHeight = display_get_gui_height();

var _slotSize = 80;
var _gap = 8;
var _padding = 16;
var _bottomMargin = 20;


// Draw the inventory bar background.
var _count = array_length(global.inventory);

var _totalW = _padding * 2 + _count * _slotSize + max(0, _count - 1) * _gap;
var _startX = (_guiWidth - _totalW) / 2;


var _barY = _guiHeight - _slotSize - _padding * 2- _bottomMargin;

var _amountArray = array_length(global.inventory);
if(_amountArray > 0){
// Draw the large inventory background.
draw_set_alpha(0.75);
draw_sprite_stretched(spr_inventoryBACK, 0, _startX, _barY, _totalW, _guiHeight - _barY - _bottomMargin);
draw_set_alpha(1);
}
// Draw each inventory item.
for (var i = 0; i < _count; i++) {
    var _x = _startX + _padding + i * (_slotSize + _gap);

    var _y = _barY + _padding;

    var _item = global.inventory[i];

// Item slot.
// Item sprite

draw_sprite_stretched(_item.sprite, 0, _x + 6, _y + 6, _slotSize - 12, _slotSize - 12);

// Draw the individual slot background.
if (i == selectedSlot) {
	draw_sprite_stretched(spr_inventorySelect, 0, _x - 4, _y - 5, _slotSize + 20, _slotSize + 20);
	draw_sprite_stretched(_item.sprite, 0, _x + 6, _y + 6, _slotSize, _slotSize); // originally 12
	}
	
	else {
        draw_sprite_stretched(spr_inventoryNOT, 0, _x, _y, _slotSize, _slotSize);
	}

// Remaining uses, drawn over the sprite.
draw_set_color(c_white);
draw_set_halign(fa_right);
draw_set_valign(fa_bottom);

draw_text( _x + _slotSize - 3, _y + _slotSize - 2, "x" + string(_item.usesLeft));
if (i == selectedSlot) {
    // Measure the name so the tag fits the text.
    var _labelW = string_width(_item.name) + 16;
    var _labelH = 24;
    var _labelX = _x + _slotSize / 2;
    var _labelY = _y - 8;

    // Draw the dark name-tag background.
    draw_set_alpha(0.85);
    draw_set_color(c_black);

    draw_rectangle(_labelX - _labelW / 2, _labelY - _labelH, _labelX + _labelW / 2, _labelY, false);

    // Draw the item name.
    draw_set_alpha(1);
    draw_set_color(c_white);
    draw_set_halign(fa_center);
    draw_set_valign(fa_middle);
	draw_set_font(fnt_pixel);

    draw_text(_labelX, _labelY - _labelH / 2, _item.name);
}
}

// Restore drawing settings.
draw_set_halign(fa_left);
draw_set_valign(fa_top);
draw_set_color(c_white);
draw_set_alpha(1);
