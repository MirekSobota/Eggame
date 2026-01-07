extends Node2D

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


#func _process(_delta: float) -> void:
	#if Input.is_action_just_pressed("open_shop"):
		#get_tree().change_scene_to_file("res://scenes/shop/Shop.tscn")

func _spawn_hens() -> void:
	# wyczyść
	for c in hens_node.get_children():
		c.queue_free()

	# stwórz tyle kur ile w GameState
	if hen_scene == null:
		return

	for i in GameState.hen_count:
		var hen := hen_scene.instantiate()
		hens_node.add_child(hen)
		hen.position = Vector2(300 + i * 80, 300)

func _refresh_ui() -> void:
	stats_label.text = "Jajka: %d\nKasa: %d\nKury: %d\nKoszt kury: %d\n(E = sklep)" % [
		GameState.eggs, GameState.money, GameState.hen_count, GameState.hen_cost
	]
