class_name TowerButton extends Button

@export var tower: PackedScene
var price: int

func _ready() -> void:
	var tower_instance := tower.instantiate() as Tower
	icon = tower_instance.icon
	price = tower_instance.base_price
	tower_instance.free()

func _on_player_money_changed(money) -> void:
	disabled = money < price
