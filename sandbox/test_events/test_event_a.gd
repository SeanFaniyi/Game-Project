extends GameEvent


func execute() -> void:
	print(GameState.get_state("power_on"))
