extends Node2D

@export var egg_scene: PackedScene
@onready var lay_timer: Timer = $LayTimer

func _ready() -> void:
	lay_timer.timeout.connect(_lay_egg)

func _lay_egg() -> void:
	if egg_scene == null:
		return
	var egg := egg_scene.instantiate()
	get_tree().current_scene.add_child(egg)
	egg.global_position = global_position + Vector2(randi_range(-20, 20), randi_range(20, 40))
