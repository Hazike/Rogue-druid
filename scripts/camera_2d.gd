extends Camera2D

@export var scroll_speed := 400

func _ready() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_CONFINED

func _physics_process(_delta: float) -> void:
	position = get_global_mouse_position()

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("zoom_up"):
		zoom += Vector2.ONE
		return
	if event.is_action_pressed("zoom_down"):
		if zoom.x <= 0.5:
			return
		if zoom.x <= 1:
			zoom = Vector2.ONE / 2
		else:
			zoom -= Vector2.ONE
