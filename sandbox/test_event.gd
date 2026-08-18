extends GameEvent


func can_run() -> bool:
	return GameManager.generator_started


func execute():
	print("TEST EVENT STARTED")

	await get_tree().create_timer(2.0).timeout

	print("TEST EVENT FINISHED")
