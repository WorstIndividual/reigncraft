extends CharacterBody3D

# public variables
@export var walk_speed = 4.8
@export var sprint_speed = 8.0
@export var stamina_change_speed = 20.0
@export var jump_force = 10.0

@export var mouse_sensitivity := 1.2
@export var min_pitch_deg := -89.0
@export var max_pitch_deg := 89.0


# private variables
var speed
var _pitch := 0.0

var max_stamina = 100.0
var stamina = 100.0

var is_escape = false

# private constants
const fall_multiplier = 1.3
const gravity = -25
const mouse_sensitivity_multiplier = 0.001

# References
@onready var head: Node3D = $Head
@onready var progress_bar: ProgressBar = $"../StaminaBar"

func _ready() -> void:
	progress_bar.value = stamina
	speed = walk_speed
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED

# Mouse Cursor
#func _input(event: InputEvent) -> void:
#	if event.is_action_pressed("ui_cancel"): # "ui_cancel" is mapped to Escape by default
#		if Input.mouse_mode == Input.MOUSE_MODE_CAPTURED:
#			Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
#		else:
#			Input.mouse_mode = Input.MOUSE_MODE_CAPTURED

# Looking
func _unhandled_input(event: InputEvent) -> void:
	
	if event.is_action_pressed("ui_cancel"):
		is_escape = !is_escape
	
	if event is InputEventMouseMotion and !is_escape:
		# Horizontal look: rotate the body (keeps forward movement aligned with facing)
		rotate_y(-event.relative.x * mouse_sensitivity * mouse_sensitivity_multiplier)

		# Vertical look: rotate the pivot and clamp so you don't flip upside down
		_pitch = clamp(
			_pitch - event.relative.y * mouse_sensitivity * mouse_sensitivity_multiplier,
			deg_to_rad(min_pitch_deg),
			deg_to_rad(max_pitch_deg)
		)
		head.rotation.x = _pitch

# Movement:
func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity.y += gravity * delta * fall_multiplier

	# Handle jump.
	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = jump_force


	# sprint & stamina
	if Input.is_action_pressed("SPRINT") and Input.is_action_pressed("FORWARD"):
		stamina = clamp((stamina - stamina_change_speed * delta) / max_stamina * 100.0, 0, 100.0)
		if stamina >= 1:
			speed = sprint_speed
		else:
			speed = walk_speed
	else :
		speed = walk_speed
		stamina = clamp((stamina + stamina_change_speed * delta) / max_stamina * 100.0, 0, 100.0)
	
	progress_bar.value = stamina

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.

	var input_dir = Input.get_vector("LEFT", "RIGHT", "FORWARD", "BACKWARD")
	var direction := (transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()
	if direction:
		velocity.x = direction.x * speed
		velocity.z = direction.z * speed
	else:
		velocity.x = move_toward(velocity.x, 0, speed)
		velocity.z = move_toward(velocity.z, 0, speed)

	move_and_slide()
