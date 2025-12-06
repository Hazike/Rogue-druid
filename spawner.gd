extends Path2D

@export var enemies_arr: Array[PackedScene]
@export var spawn_delay = 1

@onready var spawn_timer = $SpawnTimer

func _ready() -> void:
	spawn_timer.start()

func _on_timer_timeout() -> void:
	if enemies_arr:
		var enemy = enemies_arr[0].instantiate()
		add_child(enemy)
