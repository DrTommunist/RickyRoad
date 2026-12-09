enum state {
	available,
	growing
}

planter_state = state.available;
draw_bar = false;
bar_length = 50;
bar_height = 5;
progress = 0;
max_progress = bar_length;
player_nearby = false;
access_radius = 200;
growing = [
	0,
	0,
	0,
	0,
	0,
	0
]