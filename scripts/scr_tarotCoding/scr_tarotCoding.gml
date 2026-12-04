/* ======================================
			
			TAROT TIMERS
			
   ====================================== */

function tarotTimers(){

var _offset = 0;
var _timerText;
var _seconds;
var _remaining;
draw_set_font(fnt_pixel)

// The Chariot
if (chariotTime > 0) {
    _remaining = ceil(chariotTime);
    _seconds = _remaining mod 60;
    _timerText = "Chariot:" + string_format(_seconds, 2, 0);

    draw_set_halign(fa_center);
    draw_set_valign(fa_middle);
    draw_set_color(c_white);
    draw_text_transformed(x, y - 40 - _offset, _timerText, 0.25, 0.25, 0);
    _offset += 16;
}

// The World
if (global.worldTimeStopTimer > 0) {
    _remaining = ceil(global.worldTimeStopTimer);
    _seconds = _remaining mod 60;
    _timerText = "World:"+ string_format(_seconds, 2, 0);

     draw_text_transformed(x, y - 40 - _offset, _timerText, 0.25, 0.25, 0);
    _offset += 16;
}

// The High Priestess
if (waterProtectionTime > 0) {
    _remaining = ceil(waterProtectionTime);
    _seconds = _remaining mod 60;
    _timerText = "Priestess:"+ string_format(_seconds, 2, 0);

     draw_text_transformed(x, y - 40 - _offset, _timerText, 0.25, 0.25, 0);
    _offset += 16;
}

// Wheel of Fortune
if (shieldTime > 0) {
    _remaining = ceil(shieldTime);
    _seconds = _remaining mod 60;
    _timerText = "Fortune:" + string_format(_seconds, 2, 0);

     draw_text_transformed(x, y - 40 - _offset, _timerText, 0.25, 0.25, 0);
    _offset += 16;
}

// The Star
if (starTime > 0) {
    _remaining = ceil(starTime);
    _seconds = _remaining mod 60;
    _timerText = "Star:" + string_format(_seconds, 2, 0);

     draw_text_transformed(x, y - 40 - _offset, _timerText, 0.25, 0.25, 0);
    _offset += 16;
}

// Reset drawing settings
draw_set_halign(fa_left);
draw_set_valign(fa_top);
draw_set_color(c_white);

}

/* ======================================
		
			TAROT EFFECTS
			
   ====================================== */

function tarotEffects(){

//Chariot Speed Bonus
	if(chariotTime > 0){
		chariotTime = max(0, chariotTime - delta_time / 1000000);
	}

// Wheel of Fortune Shield countdown
	if (shieldTime > 0) {
		shieldTime = max(0, shieldTime - (delta_time / 1000000));
	}

	// The High Priestess Water protection timer
	if (waterProtectionTime > 0) {
		waterProtectionTime = max(0, waterProtectionTime - (delta_time / 1000000));
	}
	
	// The Star Slow Falling countdown
	if (starTime > 0) {
		starTime = max(0, starTime - (delta_time / 1000000));
	}
}
// ============================================ \\ 