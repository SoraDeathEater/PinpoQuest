/* 1)Spike falls down
2) If Spike meets obj_collision then sprite_index = spr_iceSpikeBreak (PLAY ONLY ONCE)
3) Destroy self after spr_iceSpikeBreak animation ends 
*/
y += fallSpeed;

if(place_meeting(x, y, obj_collision)){
	sprite_index = spr_iceSpikeBreak
	alarm[0] = game_get_speed(gamespeed_fps) * 0.3;
}