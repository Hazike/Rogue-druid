extends Label

func _on_player_money_changed(money) -> void:
	text = "Money: %s" %money
