class_name Tower extends Node2D

@export var fire_rate: float = 2.0
@export var damage = 5
@export var base_price = 20
@export var icon: CompressedTexture2D
@export var attack_range: int = 160
@export var type: Types.ATTACK_TYPE = Types.ATTACK_TYPE.PHYSICAL
@export var projectile_scene: PackedScene

@onready var shoot_timer = $ShootTimer

var enemies_in_range = []
var can_shoot = true

func _ready() -> void:
	can_shoot = true
	$Range/CollisionShape2D.shape.radius = attack_range

func _physics_process(_delta: float) -> void:
	shoot()

func shoot():
	if enemies_in_range.size() > 0 and can_shoot:
		can_shoot = false
		var projectile = projectile_scene.instantiate() as Projectile
		projectile.set_stats(enemies_in_range.front(), 500, damage, type)
		add_child(projectile)
		shoot_timer.start(1.0/fire_rate)

func _on_range_area_entered(area: Area2D) -> void:
	if area.is_in_group("Enemies"):
		enemies_in_range.append(area.get_parent())


func _on_range_area_exited(area: Area2D) -> void:
	if enemies_in_range.has(area.get_parent()):
		enemies_in_range.erase(area.get_parent())

func _on_shoot_timer_timeout() -> void:
	can_shoot = true
