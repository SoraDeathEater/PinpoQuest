var _emote_layer = layer_get_id("lyr_emotes");
var _text_layer = layer_get_id("lyr_text");

var _text_has_instances = false;
var _emote_has_instances = false;

with (all){
	if (layer == _emote_layer){
		_emote_has_instances = true;
		break;
	}
}

with (all){
	if (layer == _text_layer){
		_text_has_instances = true;
		break;
	}
}

if(_emote_has_instances){
	layer_destroy_instances("lyr_emotes");
}

if(_text_has_instances){
	layer_destroy_instances("lyr_text");
}

signUsed = false;