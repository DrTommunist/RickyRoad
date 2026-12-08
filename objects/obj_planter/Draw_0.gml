depth = -y;
draw_self();

if draw_bar == true {
	draw_rectangle(x-32, y-70, x-32+progress, y-70+bar_height, false);
	draw_rectangle(x-32, y-70, x-32+bar_length, y-70+bar_height, true);
}

draw_circle(x, y, 200, true);

draw_text(20, 20, player_nearby);