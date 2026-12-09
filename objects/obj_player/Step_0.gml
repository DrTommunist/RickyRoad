
// Player input
key_left = keyboard_check(vk_left) or keyboard_check(ord("A"));
key_right = keyboard_check(vk_right) or keyboard_check(ord("D"));
key_up = keyboard_check(vk_up) or keyboard_check(ord("W"));
key_down = keyboard_check(vk_down) or keyboard_check(ord("S"));

key_selection_cycle = keyboard_check_pressed(ord("Q"));


// Apply movement
input_direction = point_direction(0,0,key_right - key_left,key_down - key_up);
input_magnitude = (key_right - key_left != 0) or (key_down - key_up != 0);

hsp = lengthdir_x(input_magnitude * walk_sp, input_direction);
vsp = lengthdir_y(input_magnitude * walk_sp, input_direction);

Player_Collision();

if hsp != 0 {
	image_xscale = sign(hsp);	
}

// Cycle selected essence
if key_selection_cycle {
	for (var _i = 0; _i < array_length(inventory_array); _i ++) {
		if inventory_array[_i][2] == true {
			if (_i == array_length(inventory_array) - 1) {
				inventory_array[_i][2] = false;
				inventory_array[0][2] = true;
				break;
			}
			inventory_array[_i][2] = false;
			inventory_array[_i + 1][2] = true;
			break;
		}
	}
}
