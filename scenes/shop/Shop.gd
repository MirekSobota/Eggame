extends Control

@onready var info: Label = $VBoxContainer/InfoLabel
@onready var sell_btn: Button = $VBoxContainer/SellButton
@onready var buy_btn: Button = $VBoxContainer/BuyHenButton
@onready var back_btn: Button = $VBoxContainer/BackButton

func _ready() -> void:
	Input.set_mouse_mode(Input.MOUSE_MODE_VISIBLE)
	GameState.changed.connect(_refresh)
	sell_btn.pressed.connect(_sell)
	buy_btn.pressed.connect(_buy_hen)
	back_btn.pressed.connect(_back)
	_refresh()

func _refresh() -> void:
	info.text = "Jajka: %d | Kasa: %d | Kury: %d\nCena jajka: %d | Koszt kury: %d" % [
		GameState.eggs, GameState.money, GameState.hen_count, GameState.egg_price, GameState.hen_cost
	]
	buy_btn.disabled = not GameState.can_buy_hen()

func _sell() -> void:
	GameState.sell_all_eggs()

func _buy_hen() -> void:
	if GameState.buy_hen():
		pass

func _back() -> void:
	get_tree().change_scene_to_file("res://scenes/gameplay/Gameplay.tscn")
