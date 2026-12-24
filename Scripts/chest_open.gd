extends Node

@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var label: Label3D = $Label3D


var opened= false
var inRange = false

func _ready() -> void:
	label.visible = false


func _process(_delta: float) -> void:
	if Input.is_action_just_pressed("INTERACTION") && !opened && inRange:
		opened = true
		label.visible = false
		animation_player.play("open")
		
		

func _on_area_3d_body_entered(body: Node3D) -> void:
	if "CharacterBody3D" in body.name:
		label.visible = true
		inRange = true


func _on_area_3d_body_exited(body: Node3D) -> void:
	if "CharacterBody3D" in body.name:
		label.visible = false
		inRange = false	
	
	
