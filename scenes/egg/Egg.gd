extends Area2D
@export var value: int = 1

func on_clicked() -> void:
	GameState.add_egg(value)
	queue_free()
