extends Node2D

@onready var overlap_tile: Sprite2D = $OverlapTile
@onready var used_tiles = $Foreground.get_used_cells()
@onready var coordsLabel = $Coords

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass
	
func _physics_process(delta: float) -> void:
	var local_pos = $Ground.get_local_mouse_position()
	print("Local pos: %s" %local_pos)
	var coords = $Ground.local_to_map(local_pos)
	print("Coords: %s" %coords)
	var cell_type = $Ground.get_cell_atlas_coords(coords)
	if cell_type != Vector2i(-1, -1):
		overlap_tile.show()
		coordsLabel.show()
		overlap_tile.position = $Ground.map_to_local(coords)
		coordsLabel.position = $Ground.map_to_local(coords)
		coordsLabel.text = "(%s, %s)" %[coords.x, coords.y]
		if coords in used_tiles:
			overlap_tile.modulate = Color(1.0, 0.0, 0.0, 1.0)
		else:
			overlap_tile.modulate = Color()
	else:
		overlap_tile.hide()
	print("Cell Type: %s" %cell_type)
	
func _input(event: InputEvent) -> void:
	if event.is_action_pressed("zoom_up"):
		$Camera2D.zoom += Vector2(0.1, 0.1)
		$Camera2D.position = lerp($Camera2D.position, get_local_mouse_position(), 0.1)
	elif event.is_action_pressed("zoom_down"):
		if $Camera2D.zoom.x < 0.1:
			return
		$Camera2D.zoom -= Vector2(0.1, 0.1)
