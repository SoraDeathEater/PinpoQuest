// PAUSE MENU \\
if (!menuOpen) {
    if (keyboard_check_pressed(vk_escape)) {
        menuOpen = true;

        // Pausing Current Music \\
        var _manager = instance_find(obj_musicManager, 0);

        if (_manager != noone) {
            originalMusicInstance = _manager.musicInstance;

            if (originalMusicInstance != -1
            && audio_is_playing(originalMusicInstance)) {
                audio_pause_sound(originalMusicInstance);
            }
        }

        // PAUSE MENU MUSIC \\
        pauseMusicInstance = audio_play_sound(mus_pauseTheme, 1, true);
        audio_sound_gain(pauseMusicInstance, global.musicVolume, 0);

        // Freeze Gameplay \\
        instance_deactivate_all(true);
    }
}
else {
    // Volume Synchronized \\
    if (pauseMusicInstance != -1
    && audio_is_playing(pauseMusicInstance)) {
        audio_sound_gain(pauseMusicInstance, global.musicVolume, 0);
    }

    // Navigation keys follow the player's chosen controls.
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

    // Move through menu options.
    selectedOption += _down - _up;

    if (selectedOption < 0) {
        selectedOption = array_length(menuOptions) - 1;
    }

    if (selectedOption >= array_length(menuOptions)) {
        selectedOption = 0;
    }

    // Adjust settings with left/right.
    switch (selectedOption) {
        case 1: // Music Volume
            if (_left || _right) {
                global.musicVolume = clamp(
                    global.musicVolume + (_right - _left) * 0.05,
                    0,
                    1
                );
            }
            break;

        case 2: // Display Mode
            if (_left || _right) {
                global.fullscreen = !global.fullscreen;
                window_set_fullscreen(global.fullscreen);
            }
            break;

        case 3: // Movement Controls
            if (_left || _right) {
                global.WASDKeys = !global.WASDKeys;
                global.arrowKeys = !global.WASDKeys;
            }
            break;
    }

    // Enter confirms. Escape also resumes gameplay.
    var _confirm = keyboard_check_pressed(vk_enter);

    if (keyboard_check_pressed(vk_escape)) {
        selectedOption = 0;
        _confirm = true;
    }

    if (_confirm) {
        switch (selectedOption) {
            case 0: // Resume
            case 4: // Main Menu
                // Stop pause music.
                if (pauseMusicInstance != -1) {
                    audio_stop_sound(pauseMusicInstance);
                    pauseMusicInstance = -1;
                }

                // Resume the previous room's music.
                if (originalMusicInstance != -1) {
                    audio_resume_sound(originalMusicInstance);
                }

                menuOpen = false;

                // Restore gameplay instances.
                instance_activate_all();

                // Return to the main menu if requested.
                if (selectedOption == 4) {
                    room_goto(rm_mainMenu);
                }
                break;
        }
    }
}