extends Control

var is_paused = false
@onready var pause_menu = $PauseMenu

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("ui_cancel"):
		process_pause()
			
func process_pause():
	if is_paused:
		is_paused = false
		pause_menu.hide()
		Input.mouse_mode = Input.MOUSE_MODE_CONFINED
	else:
		is_paused = true
		pause_menu.show()
		Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	get_tree().paused = is_paused


func _on_resume_button_pressed() -> void:
	process_pause()
