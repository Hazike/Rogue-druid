extends Node2D

var score = 0

@onready var overlap_tile: Sprite2D = $OverlapTile
@onready var used_tiles = $Foreground.get_used_cells()
@onready var coords_label = $Coords
@onready var ground = $Ground

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass

func _input(event: InputEvent) -> void:
	if event is InputEventMouseMotion:
		update_mouse_pos()

func update_score(value):
	score += value
	$UI_CanvasLayer/HUD/Money.text = str(score)

func _on_spawner_spawned_enemy(enemy) -> void:
	enemy.died.connect(update_score)

func update_mouse_pos():
	var coords = ground.local_to_map(get_local_mouse_position())
	var cell_tile_data = ground.get_cell_tile_data(coords)
	if cell_tile_data == null:
		overlap_tile.hide()
		return
	overlap_tile.show()
	overlap_tile.position = ground.map_to_local(coords)
	overlap_tile.modulate = Color(0.0, 0.0, 0.0, 1.0)
	
	coords_label.position = ground.map_to_local(coords)
	
	if cell_tile_data.get_custom_data("Avaible") and used_tiles.has(coords):
		overlap_tile.modulate = Color(1.0, 0.0, 0.0, 1.0)
