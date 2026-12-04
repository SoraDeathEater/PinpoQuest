if (!menuOpen) {
    exit;
}

var _guiWidth = display_get_gui_width();
var _guiHeight = display_get_gui_height();

// Darken the gameplay behind the menu.
draw_set_alpha(0.7);
draw_set_color(c_black);
draw_rectangle(0, 0, _guiWidth, _guiHeight, false);
draw_set_alpha(1);

// Menu title.
draw_set_font(fnt_menu);
draw_set_halign(fa_center);
draw_set_valign(fa_middle);
draw_set_color(c_white);

draw_text(_guiHeight / 2, _guiHeight / 2 - 170, "PAUSED");

// Draw menu options.
var _spacing = 48;
var _startY = _guiHeight / 2 - 100;

for (var i = 0; i < array_length(menuOptions); i++) {
    var _value = "";

    switch (i) {
        case 1:
            _value = string(round(global.musicVolume * 100)) + "%";
            break;

        case 2:
            _value = global.fullscreen ? "Fullscreen" : "Windowed";
            break;

        case 3:
            _value = global.WASDKeys ? "WASD" : "Arrow Keys";
            break;
    }

    if (i == selectedOption) {
        draw_set_color(c_yellow);
    }
    else {
        draw_set_color(c_white);
    }

    var _label = menuOptions[i];

    if (_value != "") {
        _label += ": " + _value;
    }

    draw_text(
        _guiWidth / 2,
        _startY + i * _spacing,
        _label
    );
}

// Restore drawing settings.
draw_set_color(c_white);
draw_set_halign(fa_left);
draw_set_valign(fa_top);
draw_set_font(fnt_pixel);
draw_set_alpha(1);