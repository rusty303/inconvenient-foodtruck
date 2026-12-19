extends Node

signal game_entered

const IP_ADDRESS: String = "localhost"
const PORT: int = 42069


var peer: ENetMultiplayerPeer

func start_server() -> bool:
	peer = ENetMultiplayerPeer.new()
	
	var error = peer.create_server(PORT, 3)
		
	if error != OK:
		print("Server couldn't be started: ", error)
		return false
		
	multiplayer.multiplayer_peer = peer
	print("Server started successfully!")
	return true
	
	
func start_client(ip: String = IP_ADDRESS) -> bool:
	peer = ENetMultiplayerPeer.new()
	
	var error = peer.create_client(ip, PORT)
	
	if error != OK:
		print("Client couldn't be started: ", error)
		return false
	
	multiplayer.multiplayer_peer = peer
	print ("Connection started!")
	return true
	
	
func _ready() -> void:
	multiplayer.connected_to_server.connect(_on_connected)
	multiplayer.connection_failed.connect(_on_connection_failed)
	multiplayer.server_disconnected.connect(_on_server_disconnected)
	multiplayer.peer_connected.connect(on_peer_connected)
	
	
func enter_game() -> void:
	game_entered.emit()


func stop() -> void:
	multiplayer.multiplayer_peer = null
	peer = null


func _on_connected() -> void:
	print("Connected to server successfully!")
	enter_game()
	
	
func _on_server_disconnected() -> void:
	print ("Server disconnected")
	stop()
	get_tree().reload_current_scene()
	
func _on_connection_failed():
	print("Connection failed")
	stop()

func on_peer_connected(id: int) -> void:
	print("Player connected succesfully! ID: ", id)
