extends Node2D

@onready var overlap_tile: Sprite2D = $OverlapTile
@onready var used_tiles = $Foreground.get_used_cells()
@onready var coordsLabel = $Coords

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass
	
func _physics_process(delta: float) -> void:
	var local_pos = $Ground.get_local_mouse_position()
	var coords = $Ground.local_to_map(local_pos)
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
		coordsLabel.hide()
	
func _input(event: InputEvent) -> void:
	if event.is_action_pressed("zoom_up"):
		$Camera2D.zoom += Vector2.ONE
		return
	if event.is_action_pressed("zoom_down"):
		if $Camera2D.zoom.x <= 0.5:
			return
		if $Camera2D.zoom.x <= 1:
			$Camera2D.zoom = Vector2.ONE / 2
		else:
			$Camera2D.zoom -= Vector2.ONE
