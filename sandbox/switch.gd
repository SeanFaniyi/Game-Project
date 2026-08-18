class_name TestSwitch
extends StaticBody3D


signal interacted(player)


@export var object_id: StringName
@export var enabled := false


func _ready() -> void:
	ObjectRegistry.register_object(object_id, self)


func interact(player) -> void:
	if not enabled:
		print("SWITCH IS DISABLED")
		return

	print("SWITCH ACTIVATED")
	interacted.emit(player)


func enable() -> void:
	enabled = true
	print("SWITCH ENABLED")
