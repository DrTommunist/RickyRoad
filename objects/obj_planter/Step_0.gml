key_plant = keyboard_check_pressed(ord("E"));

//Check if player nearby
with obj_player {
	if point_in_circle(x, y, other.x, other.y, other.access_radius) {
		other.player_nearby = true;
	} else other.player_nearby = false;
}

if key_plant && planter_state == state.available && player_nearby {
	planter_state = state.growing;
}

if planter_state == state.growing {
	draw_bar = true;
	if progress >= max_progress {
		planter_state = state.available;
		progress = 0;
		draw_bar = false;
	}
	progress += 1;
}


