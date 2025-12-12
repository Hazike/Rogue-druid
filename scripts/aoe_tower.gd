extends Tower

@export var aoe_radius: int = 0

func _ready() -> void:
	pass

func shoot():
	if enemies_in_range.size() > 0 and can_shoot:
		can_shoot = false
		shoot_timer.start(1.0/fire_rate)
		var projectile = projectile_scene.instantiate() as Projectile
		projectile.set_stats(enemies_in_range.front(), 200, damage, Types.ATTACK_TYPE.PHYSICAL)
		projectile.radius = aoe_radius
		add_child(projectile)
		projectile.global_position = enemies_in_range.front().global_position + Vector2(0, -100)
