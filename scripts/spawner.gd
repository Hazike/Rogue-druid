extends Path2D

signal ended_wave
signal spawned_enemy

@export var spawn_delay: float = 1
@export var waves: Array[Wave]

var current_wave: Wave

@onready var spawn_timer = $SpawnTimer

var count = 0
var enemies_left = 0

func _ready() -> void:
	pass

func _on_timer_timeout() -> void:
	if not current_wave:
		return
	if count >= current_wave.quantity:
		spawn_timer.stop()
		return
	var enemy = current_wave.get_enemy().instantiate() as Enemy
	add_child(enemy)
	enemy.died.connect(_on_enemy_died)
	spawned_enemy.emit(enemy)
	count +=1
	spawn_timer.start(maxf(10.0 / current_wave.quantity, 0.067))
	
func start_next_wave():
	current_wave = waves.pop_front()
	if waves.size() == 0:
		create_new_wave(current_wave)
	print("Wave size: %s" %current_wave.quantity)
	if not current_wave:
		return
	count = 0
	enemies_left = current_wave.quantity
	current_wave.get_total_weight()
	_on_timer_timeout()

func _on_enemy_died(_value):
	enemies_left -= 1
	if enemies_left <= 0:
		ended_wave.emit()

func create_new_wave(base_wave: Wave):
	var new_wave: Wave = Wave.new()
	new_wave.quantity = roundi(base_wave.quantity * 1.1 + 1)
	new_wave.enemies = base_wave.enemies
	new_wave.get_total_weight()
	waves.append(new_wave)
