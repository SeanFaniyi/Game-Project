class_name LinearEventSequence
extends GameEvent


@export var events: Array[GameEvent] = []


func execute() -> void:
	for event in events:
		event.run()
		await event.completed
