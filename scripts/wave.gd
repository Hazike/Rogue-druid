class_name Wave extends Resource

@export var quantity: int = 0
@export var enemies: Dictionary[PackedScene, float]
var total_weight: float = 0.0

func get_total_weight() -> float:
	var sum := 0.0
	for enemy in enemies:
		sum += enemies[enemy]
	total_weight = sum
	return sum

func get_enemy():
	var rand = randf_range(0, total_weight)
	var weight_count = 0
	print("Rand: %s" %rand)
	for enemy in enemies:
		weight_count += enemies[enemy]
		print("Weight count: %s" %weight_count)
		if rand <= weight_count:
			return enemy
