extends Node2D

@export var egg_scene: PackedScene
@export var speed: float = 35.0

@onready var anim: AnimatedSprite2D = $AnimatedSprite2D
@onready var lay_timer: Timer = $LayTimer

var bounds: Rect2
var target: Vector2

func set_bounds(r: Rect2) -> void:
	bounds = r
	_pick_new_target()

func _ready() -> void:
	lay_timer.timeout.connect(_lay_egg)
	if anim:
		anim.play("idle")

func _process(delta: float) -> void:
	if bounds.size == Vector2.ZERO:
		return

	var to := target - global_position
	if to.length() < 4.0:
		_pick_new_target()
		to = target - global_position

	var v := to.normalized() * speed
	global_position += v * delta

	# clamp do pola (żeby nigdy nie wyszły)
	global_position.x = clamp(global_position.x, bounds.position.x, bounds.position.x + bounds.size.x)
	global_position.y = clamp(global_position.y, bounds.position.y, bounds.position.y + bounds.size.y)

	# animacje
	if anim:
		if v.length() > 1.0:
			anim.play("walk")
			anim.flip_h = v.x < 0
		else:
			anim.play("idle")

func _pick_new_target() -> void:
	target = Vector2(
		randf_range(bounds.position.x + 20, bounds.position.x + bounds.size.x - 20),
		randf_range(bounds.position.y + 20, bounds.position.y + bounds.size.y - 20)
	)

func _lay_egg() -> void:
	if egg_scene == null:
		return
	var egg := egg_scene.instantiate()
	get_tree().current_scene.add_child(egg)
	egg.global_position = global_position + Vector2(0, 25)
