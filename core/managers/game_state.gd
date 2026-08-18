extends Node


var state: Dictionary = {
	"power_on": false,
	"basement_unlocked": false,
	"radio_heard": false,
	"act_1_complete": false
}


func get_state(key: String, default = null):
	return state.get(key, default)


func set_state(key: String, value) -> void:
	state[key] = value
