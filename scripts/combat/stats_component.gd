extends Node
class_name StatsComponent

@export var max_hp: int = 100
@export var hp: int = 100
@export var max_mana: int = 50
@export var mana: int = 50
@export var attack: int = 10
@export var defense: int = 3

func is_dead() -> bool:
	return hp <= 0

func heal_hp(amount: int) -> void:
	hp = min(max_hp, hp + amount)

func heal_mana(amount: int) -> void:
	mana = min(max_mana, mana + amount)
