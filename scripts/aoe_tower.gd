extends Tower

@export var aoe_radius: int = 0
var aoe_collider: ShapeCast2D = null

func _ready() -> void:
	aoe_collider = ShapeCast2D.new()
	aoe_collider.shape = CircleShape2D.new()
	aoe_collider.shape.radius = aoe_radius
	aoe_collider.scale = Vector2(2, 1)
	aoe_collider.collision_mask = 4
	aoe_collider.collide_with_areas = true
	aoe_collider.collide_with_bodies = false
	aoe_collider.target_position = Vector2(0, 0)
	add_child(aoe_collider)

func shoot():
	if enemies_in_range.size() > 0 and can_shoot:
		can_shoot = false
		shoot_timer.start(1.0/fire_rate)
		aoe_collider.enabled = true
		aoe_collider.global_position = enemies_in_range.front().global_position
		aoe_collider.force_shapecast_update()
		for i in range(aoe_collider.get_collision_count()):
			var collider = aoe_collider.get_collider(i)
			if collider.is_in_group("Enemies"):
				collider.get_parent().get_damaged(damage, type)
		aoe_collider.enabled = false
