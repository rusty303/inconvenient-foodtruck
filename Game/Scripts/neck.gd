extends Node3D

@export var sensitivity := 0.003
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
	


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass

func _unhandled_input(event):
	if event is InputEventMouseMotion:
		get_parent().rotate_y(-event.relative.x * sensitivity)
		rotation.x += event.relative.y * sensitivity
		rotation.x = clamp(rotation.x, deg_to_rad(-80), deg_to_rad(80))
