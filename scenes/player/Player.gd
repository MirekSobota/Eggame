extends CharacterBody2D

@export var speed: float = 250.0
@export var margin: float = 20.0

func _physics_process(_delta: float) -> void:
	var dir := Vector2.ZERO
	dir.x = Input.get_action_strength("move_right") - Input.get_action_strength("move_left")
	dir.y = Input.get_action_strength("move_down") - Input.get_action_strength("move_up")

	velocity = dir.normalized() * speed
	move_and_slide()

	var size := get_viewport_rect().size
	global_position.x = clamp(global_position.x, margin, size.x - margin)
	global_position.y = clamp(global_position.y, margin, size.y - margin)
