extends Node3D


var peer_id: int


func setup(id: int) -> void:
	peer_id = id
	name = "Player_" + str(id)

	print("Spawned player for peer: ", peer_id)
