extends GameEvent


func execute() -> void:
	print("EVENT B START")

	await get_tree().create_timer(1.0).timeout

	print("EVENT B COMPLETE")
