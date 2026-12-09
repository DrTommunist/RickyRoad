with obj_player {
	if (point_in_circle(x,y,other.x,other.y, other.access_radius)) {
		inventory_array[other.essence_type][1] = true;
		instance_destroy(other);
	}
}

