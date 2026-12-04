var _spacing = 39;
draw_set_alpha(1);
draw_set_font(fnt_menu)
for (var i = 0; i < array_length(menu_options); i++){
	if (i == index){
		draw_set_color(c_yellow);
	}
	else{
		draw_set_color(c_blue);
	}
	
	draw_text(x, y + (i * _spacing), menu_options[i]);
}

draw_set_color(c_blue);
draw_set_font(fnt_pixel)