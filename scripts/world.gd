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
						is_placing_tile = false
						$Player.add_money(-ghost_tower.base_price)
						ghost_tower.queue_free()
		
func update_mouse_pos():
	coords = ground.local_to_map(get_local_mouse_position())
	var cell_tile_data = ground.get_cell_tile_data(coords)
	if cell_tile_data == null:
		overlap_tile.hide()
		return
	if is_placing_tile:
		avaible_tile = true
		overlap_tile.show()
		overlap_tile.position = ground.map_to_local(coords)
		overlap_tile.modulate = Color(0.0, 0.0, 0.0, 1.0)
		
		coords_label.position = ground.map_to_local(coords)
		coords_label.text = "(%s, %s)" %[coords.x, coords.y]
		coords_label.text += "\nGround -> Tile Source ID: %s, Tile ID: %s" %[ground.get_cell_source_id(coords), ground.get_cell_atlas_coords(coords)]
		ghost_tower.position = ground.map_to_local(coords)
		
		ghost_tower.show()
		
		if used_tiles.has(coords):
			ghost_tower.hide()
			avaible_tile = false
			overlap_tile.modulate = Color(1.0, 0.0, 0.0, 1.0)
			coords_label.text += "\nForeground -> Tile Source ID: %s, Tile ID: %s" %[$Foreground.get_cell_source_id(coords), $Foreground.get_cell_alternative_tile(coords)]
	else:
		coords_label.hide()
		overlap_tile.hide()

func switch_phase(next_phase):
	match next_phase:
		BUYING_PHASE:
			buyphase_menu.show()
		WAVE_PHASE:
			$EnemiesSpawner/SpawnTimer.start($EnemiesSpawner.spawn_delay)
			buyphase_menu.hide()

func process_towerbutton(tile_id):
	if ghost_tower:
		ghost_tower.free()
	is_placing_tile = true
	selected_tile = tile_id
	ghost_tower = ground.tile_set.get_source(1).get_scene_tile_scene(selected_tile).instantiate()
	ghost_tower.modulate = Color(0.0, 0.0, 0.0, 0.482)
	add_child(ghost_tower)

func _on_start_button_pressed() -> void:
	switch_phase(WAVE_PHASE)

func _on_tower_button_pressed(id: int) -> void:
	process_towerbutton(id)
