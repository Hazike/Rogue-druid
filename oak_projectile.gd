class_name Projectile extends Sprite2D

var target
var speed
var damage
var type

func _physics_process(delta: float) -> void:
	if not target:
		queue_free()
		return
	move(delta)

func set_stats(_target, _speed, _damage, _type):
	target = _target
	speed = _speed
	damage = _damage
	type = _type
	
func move(delta):
	var distance = target.position - global_position as Vector2
	var velocity = distance.normalized() * speed
	position += velocity * delta
	if distance.length() <= speed * delta:
		target.get_damaged(damage, type)
		queue_free()
