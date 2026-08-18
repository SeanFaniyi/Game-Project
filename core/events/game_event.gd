class_name GameEvent
extends Node


signal completed


func run() -> void:
	if not can_run():
		return

	await execute()

	completed.emit()


func can_run() -> bool:
	return true


func execute() -> void:
	pass
