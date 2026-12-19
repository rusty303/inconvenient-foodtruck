extends Node

const IP_ADDRESS: String = "localhost"
const PORT: int = 42069

var enter_game_after_connection: bool = false
var peer: ENetMultiplayerPeer

func start_server() -> void:
	peer = ENetMultiplayerPeer.new()
	
	var error = peer.create_server(PORT, 3)
		
	if error != OK:
		print("Server couldn't be started: ", error)
		return
		
	multiplayer.multiplayer_peer = peer
	print("Server started successfully!")
	enter_game_after_connection = true
	
	
	
func start_client() -> void:
	peer = ENetMultiplayerPeer.new()
	enter_game_after_connection = false
	
	var error = peer.create_client(IP_ADDRESS, PORT)
	
	if error != OK:
		print("Client couldn't be started: ", error)
		return
	
	multiplayer.multiplayer_peer = peer
	print ("Connection started!")
	
	
func _ready() -> void:
	multiplayer.connected_to_server.connect(_on_connected)
	multiplayer.connection_failed.connect(_on_connection_failed)
	multiplayer.peer_connected.connect(on_peer_connected)
	
	
func _on_connected() -> void:
	print("Connected to server successfully!")
	enter_game_after_connection = true
	get_tree().change_scene_to_file("res://Scenes/main_game.tscn")
	
	
func _on_connection_failed():
	print("Connection failed")

func on_peer_connected(id:int) -> void:
	print("Player connected succesfully! ID: ", id)
