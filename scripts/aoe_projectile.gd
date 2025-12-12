extends Projectile

@onready var shape_cast = $ShapeCast2D
var radius

func _ready() -> void:
	set_radius(radius)

func _physics_process(delta: float) -> void:
	if not target:
		queue_free()
		return
	if active:
		move(delta)
	
func move(delta):
	var distance = target - global_position as Vector2
	var velocity = distance.normalized() * speed
	position += velocity * delta
	if distance.length() <= speed * delta:
		shape_cast.enabled = true
		shape_cast.force_shapecast_update()
		for i in range(shape_cast.get_collision_count()):
			var collider = shape_cast.get_collider(i)
			if collider.is_in_group("Enemies"):
				shape_cast.get_collider(i).get_parent().get_damaged(damage, type)
		shape_cast.enabled = false
		active = false
		self_modulate = Color(0.0, 0.0, 0.0, 0.0)	
		$GPUParticles2D.emitting = true

func _on_gpu_particles_2d_finished() -> void:
	queue_free()

func set_radius(_radius):
	shape_cast.shape.radius = radius
	target = target.position
