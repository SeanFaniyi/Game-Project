extends Node


const PORT := 9999

var player_scene := preload("res://game/player/network_player.tscn")


func _input(event: InputEvent) -> void:
	if event.is_action_pressed("host"):
		host()

	if event.is_action_pressed("client"):
		join()


func host() -> void:
	var peer := ENetMultiplayerPeer.new()
	var error := peer.create_server(PORT)

	print("Server creation result: ", error)

	if error != OK:
		return

	multiplayer.multiplayer_peer = peer

	print("Hosting. My peer ID is: ", multiplayer.get_unique_id())

	multiplayer.peer_connected.connect(_on_peer_connected)

	# Spawn ourselves.
	spawn_player.rpc(multiplayer.get_unique_id())


func join() -> void:
	var peer := ENetMultiplayerPeer.new()
	var error := peer.create_client("127.0.0.1", PORT)

	print("Client creation result: ", error)

	if error != OK:
		return

	multiplayer.multiplayer_peer = peer

	print("Joining...")


func _on_peer_connected(peer_id: int) -> void:
	print("Peer connected: ", peer_id)

	# Only the server should tell everyone to spawn.
	spawn_player.rpc(peer_id)


@rpc("authority", "call_local")
func spawn_player(peer_id: int) -> void:
	var player := player_scene.instantiate()

	player.setup(peer_id)

	add_child(player)

	print("Player added: ", player.name)
