extends Camera2D

@export var scroll_speed := 400

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _physics_process(delta: float) -> void:
	position = clamp(get_global_mouse_position(), position - get_viewport_rect().size/2, position + get_viewport_rect().size/2)
