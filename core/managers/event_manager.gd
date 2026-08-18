extends Node



@export var test_sequence: LinearEventSequence


func run_event(event: GameEvent) -> void:
	if event == null:
		return

	event.run()
