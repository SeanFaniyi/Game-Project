extends GameEvent


func execute() -> void:
	print("EVENT C START")

	await get_tree().create_timer(3.0).timeout

	print("EVENT C COMPLETE")
