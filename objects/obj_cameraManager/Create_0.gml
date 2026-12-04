cam = view_camera[0];

camWidth = camera_get_view_width(cam);
camHeight = camera_get_view_height(cam);

// Parallax Tracking \\  { OI SORA: USE SCRIPTING LATER }
treeLayer = layer_get_id("bkg_trees");
mountainLayer = layer_get_id("bkg_mountain");

treeStartX = layer_get_x(treeLayer);
mountainStartX = layer_get_x(mountainLayer);

