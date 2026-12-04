// Determine navigation keys from the selected control scheme.
var _up = 0;
var _down = 0;
var _left = 0;
var _right = 0;

if (global.WASDKeys) {
    _up = keyboard_check_pressed(ord("W"));
    _down = keyboard_check_pressed(ord("S"));
    _left = keyboard_check_pressed(ord("A"));
    _right = keyboard_check_pressed(ord("D"));
}
else {
    _up = keyboard_check_pressed(vk_up);
    _down = keyboard_check_pressed(vk_down);
    _left = keyboard_check_pressed(vk_left);
    _right = keyboard_check_pressed(vk_right);
}

// Navigate the three settings.
index += _down - _up;

var _size = array_length(optionNames);

if (index < 0) {
    index = _size - 1;
}

if (index >= _size) {
    index = 0;
}

// Change the selected setting.
if (_left || _right) {
    switch (index) {

        // Music Volume
        case 0:
            global.musicVolume = clamp(
                global.musicVolume + (_right - _left) * 0.05,
                0,
                1
            );

            // Audio-group volume hookup goes here.
            break;

        // Display Mode
        case 1:
            global.fullscreen = !global.fullscreen;
            window_set_fullscreen(global.fullscreen);
            break;

        // Movement Controls
        case 2:
            global.WASDKeys = !global.WASDKeys;
            global.arrowKeys = !global.WASDKeys;
            break;
    }
}