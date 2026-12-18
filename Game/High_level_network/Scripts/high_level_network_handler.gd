extends Node

const IP_ADDRESS: String = "localhost"
const PORT: int = 42069

var peer: ENetMultiplayerPeer

func start_server() -> void:
	peer = ENetMultiplayerPeer.new()
	
	var error = peer.create_server(PORT, 3)
	
	if error != OK:
		print("Server couldn't be started: ", error)
		return
		
	multiplayer.multiplayer_peer = peer
	print("Server started successfully!")
	
	#peer.create_server(PORT, 3)
	#multiplayer.multiplayer_peer = peer
	
	
func start_client() -> void:
	peer = ENetMultiplayerPeer.new()
	
	var error = peer.create_client(IP_ADDRESS, PORT)
	
	if error != OK:
		print("Client couldn't be started: ", error)
		return
	
	#peer.create_client(IP_ADDRESS, PORT)
	multiplayer. multiplayer_peer = peer
	print ("Connection started!")
	
	
func _ready() -> void:
	multiplayer.connected_to_server.connect(_on_connected)
	multiplayer.connection_failed.connect(_on_connection_failed)
	
	
func _on_connected() -> void:
	print("Connected to server successfully!")
	
	
func _on_connection_failed():
	print("Connection failed")
