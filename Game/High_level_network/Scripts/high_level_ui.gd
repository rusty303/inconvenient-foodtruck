extends Control

@export var ip_input: LineEdit


func _on_server_pressed() -> void:
	if HighLevelNetworkHandler.start_server():
		HighLevelNetworkHandler.enter_game()


func _on_client_pressed() -> void:
	var ip := HighLevelNetworkHandler.IP_ADDRESS
	if ip_input and ip_input.text.strip_edges() != "":
		ip = ip_input.text.strip_edges()
	HighLevelNetworkHandler.start_client(ip)
