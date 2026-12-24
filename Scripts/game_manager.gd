extends Node3D

@onready var control: Control = $Control

func resume_game() -> void:
	pass


func Pause_game() -> void:
	pass


func exit_game() -> void:
	pass




# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	control.visible = false


func _input(event: InputEvent) -> void:
	if event.is_action_pressed("ui_cancel"):
		control.visible = !control.visible
		if control.visible:
			Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
		else:
			Input.mouse_mode = Input.MOUSE_MODE_CAPTURED


