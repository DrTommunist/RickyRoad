enum seed {
	chocolate,
	liquorice,
	raspberry,
	marshmallow,
	coconut,
	biscuit,
}

walk_sp = 6;
seed_selected = seed.chocolate;

close_x = true;
close_y = true;

// Inventory [sprite, owned?, selected?]
inventory_array = [
	[spr_inv_chocolate, true, true],
	[spr_inv_liquorice, true, false],
	[spr_inv_raspberry, false, false]
]
