extends Area2D

@export var margin: float = 10.0
@onready var anim: AnimatedSprite2D = $AnimatedSprite2D

var touch_active := false
var touch_pos := Vector2.ZERO

func _ready() -> void:
	z_index = 1000
	if anim:
		anim.play("idle") # nazwa animacji z edytora AnimatedSprite2D

func _process(_delta: float) -> void:
	var p := touch_pos if touch_active else get_viewport().get_mouse_position()

	var size := get_viewport_rect().size
	p.x = clamp(p.x, margin, size.x - margin)
	p.y = clamp(p.y, margin, size.y - margin)

	global_position = p

func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
		_click_action()

	if event is InputEventScreenTouch:
		touch_active = event.pressed
		touch_pos = event.position
		if event.pressed:
			_click_action()

	if event is InputEventScreenDrag:
		touch_active = true
		touch_pos = event.position

func _click_action() -> void:
	# animacja kliknięcia (jeśli masz)
	if anim and anim.sprite_frames and anim.sprite_frames.has_animation("click"):
		anim.play("click")

	for a in get_overlapping_areas():
		if a.has_method("on_clicked"):
			a.on_clicked()
			return
