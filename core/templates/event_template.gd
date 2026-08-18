# Event started directly by EventManager.
# Useful for story progression, questlines, or system-driven events.

extends GameEvent


@export var target_id: StringName


func _ready() -> void:
	pass


func execute() -> void:
	pass


func can_run() -> bool:
	return true


func get_target() -> Node:
	return ObjectRegistry.get_object(target_id)
