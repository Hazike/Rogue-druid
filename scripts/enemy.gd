class_name Enemy extends PathFollow2D

signal died

@export var speed = 100
@export var health = 100
@export var value = 10
@export var defense_type: Types.DEFENSE_TYPE = Types.DEFENSE_TYPE.MEDIUM

@onready var health_bar = $HealthBar as ProgressBar

var is_dead = false

func _ready() -> void:
	health_bar.max_value = health
	health_bar.value = health
	
func _physics_process(delta: float) -> void:
	progress += speed * delta
	if progress_ratio >= 0.99:
		value = -value
		die()

func get_damaged(damage, type):
	if is_dead:
		return
	var health_before = health
	health -= damage * Types.damage_table[defense_type][type]
	health_bar.value = health
	print("Health: %s Health After: %s Damage: %s Damage Type: %s Defense Type: %s" %[health_before, health, damage, type, defense_type])
	if health <= 0:
		die()

func die():
	if is_dead:
		return
	is_dead = true
	died.emit(value)
	queue_free()
