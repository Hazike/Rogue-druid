class_name Tower extends Node2D

@export var fire_rate = 2
@export var damage = 5
@export var base_price = 20
@export var icon: CompressedTexture2D
@export var attack_range: int = 160
@export var aoe_radius: int = 0
@export var type: Types.ATTACK_TYPE = Types.ATTACK_TYPE.PHYSICAL

@onready var shoot_timer = $ShootTimer

var enemies_in_range = []
var can_shoot = true
var aoe_collider: ShapeCast2D = null

func _ready() -> void:
	can_shoot = true
	$Range/CollisionShape2D.shape.radius = attack_range
	if aoe_radius > 0:
		aoe_collider = ShapeCast2D.new()
		aoe_collider.shape = CircleShape2D.new()
		aoe_collider.shape.radius = aoe_radius
		aoe_collider.scale = Vector2(2, 1)
		aoe_collider.collision_mask = 4
		aoe_collider.collide_with_areas = true
		aoe_collider.collide_with_bodies = false
		aoe_collider.target_position = Vector2(0, 0)
		add_child(aoe_collider)
		

func _physics_process(_delta: float) -> void:
	shoot()

func shoot():
	if enemies_in_range.size() > 0 and can_shoot:
		can_shoot = false
		enemies_in_range.front().get_damaged(damage, type)
		shoot_timer.start(1.0/fire_rate)
		if aoe_collider:
			aoe_collider.enabled = true
			aoe_collider.global_position = enemies_in_range.front().global_position
			aoe_collider.force_shapecast_update()
			for i in range(aoe_collider.get_collision_count()):
				var collider = aoe_collider.get_collider(i)
				if collider.is_in_group("Enemies"):
					collider.get_parent().get_damaged(damage, type)
			aoe_collider.enabled = false

func _on_range_area_entered(area: Area2D) -> void:
	if area.is_in_group("Enemies"):
		enemies_in_range.append(area.get_parent())


func _on_range_area_exited(area: Area2D) -> void:
	if enemies_in_range.has(area.get_parent()):
		enemies_in_range.erase(area.get_parent())

func _on_shoot_timer_timeout() -> void:
	can_shoot = true
