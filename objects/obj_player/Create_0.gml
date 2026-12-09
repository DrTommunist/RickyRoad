enum seed {
	chocolate,
	liquorice,
	raspberry,
	marshmallow,
	coconut,
	biscuit,
}

collision_map = layer_tilemap_get_id(layer_get_id("Coll"));

walk_sp = 6;
seed_selected = seed.chocolate;

energy = 10;

close_x = true;
close_y = true;

// Inventory [sprite, owned?, selected?]
inventory_array = [
	[spr_inv_chocolate, false, true],
	[spr_inv_liquorice, false, false],
	[spr_inv_raspberry, false, false],
	[spr_inv_marshmallow, false, false],
	[spr_inv_coconut, false, false],
	[spr_inv_biscuit, false, false]
]