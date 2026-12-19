extends CharacterBody3D

@onready var neck :=$"neck(insert charlie kirk joke here)"
@onready var camera :=$"neck(insert charlie kirk joke here)/Camera3D"
@export var head_parts: Array[MeshInstance3D]


const SPEED = 5.0
const JUMP_VELOCITY = 4.5


func _enter_tree() -> void:
	set_multiplayer_authority(name.to_int())
	

func _ready():
	if !is_multiplayer_authority():
		return
	camera.make_current()
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
	for part in head_parts:
		part.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_SHADOWS_ONLY


func _physics_process(delta: float) -> void:
	if !is_multiplayer_authority():
		return
		 
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Handle jump.
	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var input_dir := Input.get_vector("movement_right", "movement_left", "movement_backward", "movement_forward")
	var direction := (transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()
	if direction:
		velocity.x = direction.x * SPEED
		velocity.z = direction.z * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
		velocity.z = move_toward(velocity.z, 0, SPEED)

	move_and_slide()


func _input(event: InputEvent) -> void:
	if !is_multiplayer_authority():
		return
		
	if event is InputEventMouseButton:
		Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
	elif event.is_action_pressed("ui_cancel"):
		Input.mouse_mode = Input.MOUSE_MODE_VISIBLE

	
