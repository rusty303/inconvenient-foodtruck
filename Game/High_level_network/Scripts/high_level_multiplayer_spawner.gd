extends MultiplayerSpawner

@export var network_player: PackedScene

func _ready() -> void:
	HighLevelNetworkHandler.game_entered.connect(_on_game_entered)
	
	
func _on_game_entered() -> void:
	if multiplayer.is_server():
		if !multiplayer.peer_disconnected.is_connected(_remove_player):
			multiplayer.peer_disconnected.connect(_remove_player)
		_spawn_player(1)
	else:
		_client_ready.rpc_id(1)
		

@rpc("any_peer", "call_remote", "reliable")

func _client_ready() -> void:
	if !multiplayer.is_server():
		return
	_spawn_player(multiplayer.get_remote_sender_id())
	
	
func _spawn_player(id: int) -> void:
	var players := get_node(spawn_path)
	if players.has_node(str(id)):
		return
	var player := network_player.instantiate()
	player.name = str(id)
	players.add_child(player)
	

func _remove_player(id: int) -> void:
	var players := get_node(spawn_path)
	if players.has_node(str(id)):
		players.get_node(str(id)).queue_free()
	
