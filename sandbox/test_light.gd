extends OmniLight3D

var is_on := false
var event_free := true

func turn_on():
	if event_free:
		is_on = true
		visible = true
		
func turn_off():
	if event_free:
		is_on = false
		visible = false
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
