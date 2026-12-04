

var _newMusic = noone;

switch (room) {

    // MENU ROOMS
    case rm_titleScreen:
    case rm_mainMenu:
    case rm_options:
        _newMusic = mus_mainTheme;
        break;

    case rm_gameOver:
        break;


    // GAME ROOMS
    case rm_grass1:
        // _newMusic = mus_grassLand;
        break;

    case rm_mount1:
        // _newMusic = mus_mountainLand;
        break;
}

if (_newMusic != currentMusic) {

    // Stop the previous track.
    if (musicInstance != -1) {
        if (audio_is_playing(musicInstance)) {
            audio_stop_sound(musicInstance);
        }
    }

	currentMusic = _newMusic;
    musicInstance = -1;

    // Start the new track if this room has one.
    if (currentMusic != noone) {
        musicInstance = audio_play_sound(currentMusic, 1, true);
        audio_sound_gain(musicInstance, global.musicVolume, 0);
    }
}

// Keep the current music volume updated.
if (musicInstance != -1) {
    if (audio_is_playing(musicInstance)) {
        audio_sound_gain(musicInstance, global.musicVolume, 0);
    }
}