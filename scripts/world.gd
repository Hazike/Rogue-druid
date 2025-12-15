extends Node2D

enum {
	BUYING_PHASE,
	WAVE_PHASE
}

@onready var overlap_tile: Sprite2D = $OverlapTile
@onready var used_tiles = $Foreground.get_used_cells()
@onready var coords_label = $Coords
@onready var ground = $Ground as TileMapLayer
@onready var buyphase_menu = $UI_CanvasLayer/HUD/BuyPhaseMenu

var coords

var phase = BUYING_PHASE
var is_placing_tile = false
var selected_tile
var avaible_tile = false
var ghost_tower

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	test_random()
	phase = BUYING_PHASE

func _input(event: InputEvent) -> void:
	if event is InputEventMouseMotion:
		update_mouse_pos()

func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventMouseButton:
		match event.button_index:
			1:
				if is_placing_tile and avaible_tile:
					if ghost_tower.base_price <= $Player.money:
						$Foreground.set_cell(coords, 1, Vector2i.ZERO, selected_tile)
						used_tiles = $Foreground.get_used_cells()
						is_placing_tile = false
						$Player.add_money(-ghost_tower.base_price)
						ghost_tower.queue_free()
		
func update_mouse_pos():
	coords = ground.local_to_map(get_local_mouse_position())
	avaible_tile = check_tile_availability(coords)
	if is_placing_tile:
		var local_coords = ground.map_to_local(coords)
		overlap_tile.show()
		overlap_tile.position = local_coords
		overlap_tile.modulate = Color(0.0, 0.0, 0.0, 1.0)
		
		coords_label.show()
		coords_label.position = local_coords
		coords_label.text = "(%s, %s)" %[coords.x, coords.y]
		coords_label.text += "\nGround -> Tile Source ID: %s, Tile ID: %s" %[ground.get_cell_source_id(coords), ground.get_cell_atlas_coords(coords)]
		ghost_tower.position = local_coords
		
		ghost_tower.show()
		
		if not avaible_tile:
			overlap_tile.modulate = Color(1.0, 0.0, 0.0, 1.0)
		
		if used_tiles.has(coords):
			ghost_tower.hide()
	else:
		coords_label.hide()
		overlap_tile.hide()

func switch_phase(next_phase):
	match next_phase:
		BUYING_PHASE:
			buyphase_menu.show()
		WAVE_PHASE:
			$EnemiesSpawner.start_next_wave()
			buyphase_menu.hide()

func process_towerbutton(tile_id):
	if ghost_tower:
		ghost_tower.free()
	is_placing_tile = true
	selected_tile = tile_id
	ghost_tower = ground.tile_set.get_source(1).get_scene_tile_scene(selected_tile).instantiate()
	ghost_tower.modulate = Color(0.0, 0.0, 0.0, 0.482)
	add_child(ghost_tower)
	
func check_tile_availability(_coords):
	var tile_data = ground.get_cell_tile_data(coords)
	if not tile_data:
		return false
	if not tile_data.get_custom_data("Avaible"):
		return false
	if used_tiles.has(_coords):
		return false
	return true

func _on_start_button_pressed() -> void:
	switch_phase(WAVE_PHASE)

func _on_tower_button_pressed(id: int) -> void:
	process_towerbutton(id)

func _on_enemies_spawner_ended_wave() -> void:
	switch_phase(BUYING_PHASE)

func test_random():
	var rng = RandomNumberGenerator.new()
	rng.randomize()
	var seed_string = String.num_uint64(rng.seed, 36, true)
	print("Seed: %s" %seed_string)
	print("Seed: %s" %rng.seed)
	print("Randf: %s" %rng.randf())
	print("State: %s" %rng.state)
	print("Randf: %s" %rng.randf())
	print("State: %s" %rng.state)
	
