extends Node

var eggs: int = 0
var money: int = 0

var hen_count: int = 3
var egg_price: int = 1
var hen_cost: int = 10

signal changed

func add_egg(amount: int = 1) -> void:
	eggs += amount
	emit_signal("changed")

func sell_all_eggs() -> void:
	money += eggs * egg_price
	eggs = 0
	emit_signal("changed")

func can_buy_hen() -> bool:
	return money >= hen_cost

func buy_hen() -> bool:
	if not can_buy_hen():
		return false
	money -= hen_cost
	hen_count += 1
	hen_cost = int(round(hen_cost * 1.25)) # rośnie koszt
	emit_signal("changed")
	return true
