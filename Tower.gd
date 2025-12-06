extends Node2D

@export var fire_rate = 2
@export var damage = 5

@onready var shoot_timer = $ShootTimer

var enemies_in_range = []
var can_shoot = true

func _ready() -> void:
	pass

func _physics_process(delta: float) -> void:
	shoot()

func shoot():
	if enemies_in_range.size() > 0 and can_shoot:
		enemies_in_range.back().get_damaged(damage)
		can_shoot = false
		shoot_timer.start(1.0/fire_rate)

func _on_range_area_entered(area: Area2D) -> void:
	if area.is_in_group("Enemies"):
		enemies_in_range.append(area.get_parent())


func _on_range_area_exited(area: Area2D) -> void:
	if enemies_in_range.has(area.get_parent()):
		enemies_in_range.erase(area.get_parent())
		print(enemies_in_range)

func _on_shoot_timer_timeout() -> void:
	can_shoot = true
