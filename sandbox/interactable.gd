extends StaticBody3D


signal interacted(player)


@export var event: GameEvent
@export var object_id: StringName

func _ready() -> void:
	ObjectRegistry.register_object(object_id, self)

func interact(player) -> void:
	print("I was interacted by ", player.name)
	EventManager.run_event(event)
	interacted.emit(player)
