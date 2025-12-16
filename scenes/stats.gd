extends VBoxContainer

@onready var fps_label = $FpsLabel
@onready var tickrate_label = $TickrateLabel

func _process(delta: float) -> void:
	var fps = Engine.get_frames_per_second()
	fps_label.text = "FPS: %s" %fps

func _physics_process(delta: float) -> void:
	var tickrate = roundi(1.0 / delta)
	tickrate_label.text = "Tickrate: %s" %tickrate
