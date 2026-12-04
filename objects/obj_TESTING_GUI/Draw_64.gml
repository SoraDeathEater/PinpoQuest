draw_set_colour(c_red);
draw_set_alpha(0.25);
draw_set_halign(fa_left);
draw_set_font(fnt_pixel);
draw_text_transformed(x + 50, y + 670, string("TESTING ONLY!! NOT FINAL GAMEPLAY! TESTING ONLY!!!") + "", 2, 2, 0);
draw_set_colour(c_black);
draw_set_alpha(0.15);
draw_text_transformed(x + 200, y + 350, string("ROSELIGHT STUDIOS") + "", 4, 4, 0);
draw_set_colour(c_red);
draw_set_alpha(0.25);
draw_text_transformed(x + 50, y + 50, string("TESTING ONLY!! NOT FINAL GAMEPLAY! TESTING ONLY!!!") + "", 2, 2, 0);

switch(room){
		case(rm_grass1):
		draw_set_font(fnt_otherPixels);
		draw_text(x + 130, y + 200, "OVERALL PURSE = " + string(global.coinsObtained));
		draw_text(x + 100, y + 160, "X = " + string(obj_TEST_PLAYER.x) + "Y = " + string(obj_TEST_PLAYER.y));
		draw_text(x + 150, y + 260, "Lives = " + string(global.livesLeft) + "HP = " + string(obj_TEST_PLAYER.hp));
		break;
		case(rm_grass2):
		draw_set_font(fnt_otherPixels);
		draw_text(x + 130, y + 200, "OVERALL PURSE = " + string(global.coinsObtained));
		draw_text(x + 100, y + 160, "X = " + string(obj_TEST_PLAYER.x) + "Y = " + string(obj_TEST_PLAYER.y));
		draw_text(x + 150, y + 260, "Lives = " + string(global.livesLeft) + "HP = " + string(obj_TEST_PLAYER.hp));
		break;
		case(rm_grass3):
		draw_set_font(fnt_otherPixels);
		draw_text(x + 130, y + 200, "OVERALL PURSE = " + string(global.coinsObtained));
		draw_text(x + 100, y + 160, "X = " + string(obj_TEST_PLAYER.x) + "Y = " + string(obj_TEST_PLAYER.y));
		draw_text(x + 150, y + 260, "Lives = " + string(global.livesLeft) + "HP = " + string(obj_TEST_PLAYER.hp));
		break;
		case(rm_mount1):
		draw_set_font(fnt_otherPixels);
		draw_text(x + 130, y + 200, "OVERALL PURSE = " + string(global.coinsObtained));
		draw_text(x + 100, y + 160, "X = " + string(obj_TEST_PLAYER.x) + "Y = " + string(obj_TEST_PLAYER.y));
		draw_text(x + 150, y + 260, "Lives = " + string(global.livesLeft) + "HP = " + string(obj_TEST_PLAYER.hp));
		break;
}
draw_set_alpha(1);