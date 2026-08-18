# World object that can be interacted with.
# Can trigger an event and/or identify itself through ObjectRegistry.

extends StaticBody3D


signal interacted(player)


@export var object_id: StringName
@export var event: GameEvent


func _ready() -> void:
	ObjectRegistry.register_object(object_id, self)


func interact(player) -> void:
	if event != null:
		EventManager.run_event(event)

	interacted.emit(player)


func can_interact(player) -> bool:
	return true


func enable() -> void:
	pass


func disable() -> void:
	pass
