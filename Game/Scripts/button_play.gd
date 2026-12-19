extends Button

func _pressed() -> void:
	get_tree().get_first_node_in_group("main_menu").show_multiplayer_config()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass
