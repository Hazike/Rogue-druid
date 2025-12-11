extends Path2D

signal spawned_enemy

@export var spawn_delay: float = 1
@export var waves: Array[Wave]

var current_wave: Wave

@onready var spawn_timer = $SpawnTimer

var count = 0

func _ready() -> void:
	current_wave = waves[1]
	current_wave.get_total_weight()

func _on_timer_timeout() -> void:
	if not current_wave:
		return
	if count >= current_wave.quantity:
		spawn_timer.stop()
		return
	var enemy = current_wave.get_enemy().instantiate()
	add_child(enemy)
	spawned_enemy.emit(enemy)
	count +=1
	spawn_timer.start(spawn_delay)
	#if enemies_arr.size() <= 0 or count >= quantity:
		#spawn_timer.stop()
		#return
	#var enemy = enemies_arr[randi_range(0, enemies_arr.size() - 1)].instantiate()
	#add_child(enemy)
	#spawned_enemy.emit(enemy)
	#count += 1
	#spawn_timer.start(randf_range(spawn_delay - spawn_delay * 0.2, spawn_delay))
