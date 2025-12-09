class_name Tower extends Node2D

@export var fire_rate = 2
@export var damage = 5
@export var base_price = 20
@export var icon: CompressedTexture2D
@export var attack_range: int = 160
@export var aoe_radius: int = 0

@onready var shoot_timer = $ShootTimer

var enemies_in_range = []
var can_shoot = true
var aoe_collider: Area2D = null

func _ready() -> void:
	$Range/CollisionShape2D.shape.radius = attack_range
	if aoe_radius > 0:
		aoe_collider = Area2D.new() as Area2D
		aoe_collider.collision_mask = 4
		aoe_collider.collision_layer = 2
		add_child(aoe_collider)
		var aoe_shape = CollisionShape2D.new() as CollisionShape2D
		aoe_shape.shape = CircleShape2D.new()
		aoe_shape.shape.radius = aoe_radius
		aoe_shape.scale = Vector2(2, 1)
		aoe_collider.add_child(aoe_shape)

func _physics_process(_delta: float) -> void:
	shoot()

func shoot():
	if enemies_in_range.size() > 0 and can_shoot:
		enemies_in_range.front().get_damaged(damage)
		can_shoot = false
		shoot_timer.start(1.0/fire_rate)
		if aoe_collider:
			aoe_collider.global_position = enemies_in_range.front().global_position
			var enemies_in_aoe_range = aoe_collider.get_overlapping_areas()
			for enemy in enemies_in_aoe_range:				
				if enemy.is_in_group("Enemies"):
					enemy.get_parent().get_damaged(damage)

func _on_range_area_entered(area: Area2D) -> void:
	if area.is_in_group("Enemies"):
		enemies_in_range.append(area.get_parent())


func _on_range_area_exited(area: Area2D) -> void:
	if enemies_in_range.has(area.get_parent()):
		enemies_in_range.erase(area.get_parent())

func _on_shoot_timer_timeout() -> void:
	can_shoot = true
