
var player = collision_rectangle(bbox_left, bbox_top - 3, bbox_right, bbox_top + 3, obj_TEST_PLAYER, false, true);

if (player != noone && !isCrumbling)
{
    if (player.bbox_bottom <= bbox_top + 3
    && player.vSpeed >= 0)
    {
        isCrumbling = true;
        sprite_index = spr_timedBreak;

        alarm[0] = crumbleTimer * game_get_speed(gamespeed_fps);
    }
}