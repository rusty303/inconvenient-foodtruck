extends MultiplayerSpawner

@export var network_player: PackedScene

func _ready() -> void:
	multiplayer.peer_connected.connect(_on_peer_connected)
	
	if multiplayer.is_server():
		spawn_player.call_deferred(1)
		

func _on_peer_connected(id: int):
	spawn_player.call_deferred(id)
	
	
func spawn_player(id: int) -> void:
	if !multiplayer.is_server(): return
	
	var players = get_node(spawn_path)
	
	if players.has_node(str(id)): return
	
	var player = network_player.instantiate()
	player.name = str(id)
	player.set_multiplayer_authority(id, true)
	
	players.add_child(player)
