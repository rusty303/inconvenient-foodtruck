extends Control


func _on_server_pressed() -> void:
	HighLevelNetworkHandler.start_server()
	enter_game()


func _on_client_pressed() -> void:
	HighLevelNetworkHandler.start_client()
	enter_game()


func enter_game() -> void:
	get_tree().change_scene_to_file("res://Scenes/main_game.tscn")
