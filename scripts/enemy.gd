extends PathFollow2D

signal died

@export var speed = 100
@export var health = 100
@export var value = 10

@onready var health_bar = $HealthBar as ProgressBar

func _ready() -> void:
	health_bar.max_value = health
	health_bar.value = health
	
func _physics_process(delta: float) -> void:
	progress += speed * delta

func get_damaged(damage):
	health -= damage
	health_bar.value = health
	if health <= 0:
		die()

func die():
	died.emit(value)
	queue_free()
