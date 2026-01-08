extends Node2D

@export var chicken_area_top: float = 330.0 # od jakiej wysokości zaczyna się "dół"


@export var hen_scene: PackedScene
@onready var hens_node: Node2D = $Hens
@onready var stats_label: Label = $UI/StatsLabel

func _ready() -> void:
	Input.set_mouse_mode(Input.MOUSE_MODE_HIDDEN)
	GameState.changed.connect(_on_state_changed)
	_on_state_changed()

func _on_state_changed() -> void:
	_spawn_hens()
	_refresh_ui()
	
func _get_chicken_bounds() -> Rect2:
	var size := get_viewport_rect().size # u Ciebie 768x512
	return Rect2(Vector2(0, chicken_area_top), Vector2(size.x, size.y - chicken_area_top))



#func _process(_delta: float) -> void:
	#if Input.is_action_just_pressed("open_shop"):
		#get_tree().change_scene_to_file("res://scenes/shop/Shop.tscn")

func _spawn_hens() -> void:
	for c in hens_node.get_children():
		c.queue_free()

	if hen_scene == null:
		return

	var bounds := _get_chicken_bounds()

	for i in GameState.hen_count:
		var hen := hen_scene.instantiate()
		hens_node.add_child(hen)

		hen.global_position = Vector2(
			160 + i * 120,
			bounds.position.y + bounds.size.y * 0.5
		)

		if hen.has_method("set_bounds"):
			hen.set_bounds(bounds)

		


func _refresh_ui() -> void:
	stats_label.text = "Jajka: %d\nKasa: %d\nKury: %d\nKoszt kury: %d\n(E = sklep)" % [
		GameState.eggs, GameState.money, GameState.hen_count, GameState.hen_cost
	]
