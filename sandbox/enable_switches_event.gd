extends GameEvent


@export var target_id: StringName


func execute() -> void:
	var target = ObjectRegistry.get_object(target_id)

	if target == null:
		return

	target.enable()
