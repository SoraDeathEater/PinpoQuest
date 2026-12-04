		if(instance_exists(obj_TEST_PLAYER)){
		totalCoins = obj_TEST_PLAYER.currentCoins + global.coinsObtained;
		}

switch(room){
	case(rm_titleScreen):
		instance_create_layer(x, y, "Instances", obj_titleName);
		draw_set_colour(c_blue);
		draw_set_alpha(1);
		draw_set_font(fnt_otherPixels);
		draw_text(x + 400, y + 300, string ("Press Enter"));
		break;
		
	case(rm_grass1):
		draw_sprite_ext(spr_coinIcon, 0, x + 100, y + 100, image_xscale + 2, image_yscale + 2, 0, $FFFFFF & $ffffff, 1);
		draw_set_colour($FF72DBE5 & $ffffff);draw_set_alpha(1);
		draw_text_transformed(x + 100, y + 100, string("Coins Obtained: ") + string(totalCoins), 1, 1, 0);
		draw_set_font(fnt_pixel);
		break;
		
	case(rm_grass2):
		draw_sprite_ext(spr_coinIcon, 0, x + 100, y + 100, image_xscale + 2, image_yscale + 2, 0, $FFFFFF & $ffffff, 1);
		draw_set_colour($FF72DBE5 & $ffffff);draw_set_alpha(1);
		draw_text_transformed(x + 100, y + 100, string("Coins Obtained: ") + string(totalCoins), 1, 1, 0);
		draw_set_font(fnt_pixel);
		break;
		
	case(rm_grass3):
		draw_sprite_ext(spr_coinIcon, 0, x + 100, y + 100, image_xscale + 2, image_yscale + 2, 0, $FFFFFF & $ffffff, 1);
		draw_set_colour($FF72DBE5 & $ffffff);draw_set_alpha(1);
		draw_text_transformed(x + 100, y + 100, string("Coins Obtained: ") + string(totalCoins), 1, 1, 0);
		draw_set_font(fnt_pixel);
		break;
		
	case(rm_mount1):
		draw_sprite_ext(spr_coinIcon, 0, x + 100, y + 100, image_xscale + 2, image_yscale + 2, 0, $FFFFFF & $ffffff, 1);
		draw_set_colour($FF72DBE5 & $ffffff);draw_set_alpha(1);
		draw_text_transformed(x + 100, y + 100, string("Coins Obtained: ") + string(totalCoins), 1.5, 1.5, 0);
		draw_set_font(fnt_pixel);
		break;
		
	case(rm_collectibles):
		draw_set_font(fnt_menu);
		draw_set_alpha(1);
		draw_set_colour(c_blue);
		draw_text_transformed(x + 100, y + 100, string("Collectibles: ") + string(global.collectObtained) + string("/18"), 2, 2, 0);
		draw_set_font(fnt_pixel);
		break;
		
	case(rm_gameOver):
		draw_set_font(fnt_menu);
		draw_set_colour(c_grey);
		draw_text_transformed(x + 400, y + 200, "GAME OVER", 3, 3, 0)
		
		// Game Over Buttons
		var _spacing = 39;
		draw_set_alpha(1);
		draw_set_font(fnt_menu)
		for (var i = 0; i < array_length(gameOver_options); i++){
		if (i == index){
			draw_set_color(c_grey);
		}
		else{
			draw_set_color(c_blue);
		}
	
		draw_text(x, y + (i * _spacing), gameOver_options[i]);
		}

		draw_set_color(c_blue);
		draw_set_font(fnt_pixel)
		
	}
	
