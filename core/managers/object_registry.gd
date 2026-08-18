extends Node


var objects: Dictionary = {}


func register_object(id: StringName, object: Node) -> void:
	if objects.has(id):
		push_error("Duplicate object ID: " + str(id))
		return

	objects[id] = object


func unregister_object(id: StringName) -> void:
	objects.erase(id)


func get_object(id: StringName) -> Node:
	return objects.get(id)
