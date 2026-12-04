var _spacing = 50;

draw_set_alpha(1);
draw_set_font(fnt_menu);
draw_set_halign(fa_left);
draw_set_valign(fa_top);

for (var i = 0; i < array_length(optionNames); i++) {

    if (i == index) {
        draw_set_color(c_black);
    }
    else {
        draw_set_color(c_blue);
    }

    draw_text(x, y + i * _spacing, optionNames[i]);

    var _value = "";

    switch (i) {
        case 0:
            _value = string(round(global.musicVolume * 100)) + "%";
            break;

        case 1:
            _value = global.fullscreen
                ? "Fullscreen"
                : "Windowed";
            break;

        case 2:
            _value = global.WASDKeys
                ? "WASD"
                : "Arrow Keys";
            break;
    }

    draw_text(x + 250, y + i * _spacing, _value);
}

draw_set_color(c_blue);
draw_set_font(fnt_pixel);