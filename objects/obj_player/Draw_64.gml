for (var _i = 0; _i < array_length(inventory_array); _i ++) {
	var _squarel, _squarer, _squaret, _squareb, _squarecentrex, _squarecentrey
	_squarel = 50 + 150 * _i;
	_squarer = 150 + 150 * _i;
	_squaret = room_height - 150;
	_squareb = room_height - 50;
	_squarecentrex = _squarer - ((_squarer - _squarel) / 2);
	_squarecentrey = _squareb - ((_squareb - _squaret) / 2);
	
	// Draw inventory boxes
	for (var _j = 0; _j <= 4; _j ++) {
			draw_rectangle(50 + 150*_i + _j, room_height-150 + _j, 150 + 150 * _i - _j, room_height-50 - _j, true);
	}
	
	// Draw sprite if owned
	if inventory_array[_i][1] == true {
		draw_sprite(inventory_array[_i][0], 0, _squarecentrex, _squarecentrey);		
	}
	
	// Draw if selected
	if inventory_array[_i][2] == true {
		draw_set_colour(c_lime);
		for (var _j = 1; _j <= 5; _j ++) {
			draw_rectangle(50 + 150*_i - _j, room_height-150 - _j, 150 + 150 * _i + _j, room_height-50 + _j, true);
		}
		draw_set_colour(c_white);
	}
}

draw_set_colour(c_lime);
draw_rectangle(45,45,55+energy-1,105, false);
draw_set_colour(c_green);
draw_rectangle(50,50,50+energy-1,100, false);
draw_set_colour(c_white);