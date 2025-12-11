class_name TowerButton extends Button

@export var tower: PackedScene
var tower_scene

func _ready() -> void:
	tower_scene = tower.instantiate()
	icon = tower_scene.icon

func _on_player_money_changed(money) -> void:
	if money < tower_scene.base_price:
		disabled = true
	else:
		disabled = false
