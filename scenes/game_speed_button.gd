extends Button

@export var ratio: float = 1.0

func _on_button_down() -> void:
	Engine.time_scale = Engine.time_scale * ratio
