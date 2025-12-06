extends PathFollow2D

@export var speed = 100
@export var health = 100

@onready var health_bar = $HealthBar

func _ready() -> void:
	health_bar.value = health

func _physics_process(delta: float) -> void:
	progress += speed * delta

func get_damaged(damage):
	health -= damage
	health_bar.value = health
