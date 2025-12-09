extends Path2D

signal spawned_enemy

@export var enemies_arr: Array[PackedScene]
@export var spawn_delay: float = 1
@export var quantity = 10

@onready var spawn_timer = $SpawnTimer

var count = 0

func _ready() -> void:
	Engine.time_scale = 0.5

func _on_timer_timeout() -> void:
	if enemies_arr.size() <= 0 or count >= quantity:
		spawn_timer.stop()
		return
	var enemy = enemies_arr[randi_range(0, enemies_arr.size() - 1)].instantiate()
	add_child(enemy)
	spawned_enemy.emit(enemy)
	count += 1
