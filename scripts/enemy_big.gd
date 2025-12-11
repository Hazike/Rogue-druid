extends Enemy

func _ready() -> void:
	health_bar.max_value = health
	health_bar.value = health
	scale = Vector2(1.2, 1.2)
