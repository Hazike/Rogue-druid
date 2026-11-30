extends Node

signal money_changed

var health = 100
var money = 100

func _ready() -> void:
	money_changed.emit.call_deferred(money)

func _on_enemies_spawner_spawned_enemy(enemy) -> void:
	enemy.died.connect(add_money)
	
func add_money(value):
	money += value
	money_changed.emit(money)
