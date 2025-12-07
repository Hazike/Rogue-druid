extends Path2D

signal spawned_enemy

@export var enemies_arr: Array[PackedScene]
@export var spawn_delay = 1

@onready var spawn_timer = $SpawnTimer

func _ready() -> void:
	spawn_timer.start(spawn_delay)

func _on_timer_timeout() -> void:
	if enemies_arr:
		var enemy = enemies_arr[randi_range(0, enemies_arr.size() - 1)].instantiate()
		add_child(enemy)
		spawned_enemy.emit(enemy)
