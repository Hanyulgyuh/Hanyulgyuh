extends Node
class_name HealthComponent

signal died
signal hp_changed(current: int, max_hp: int)

@export var stats: StatsComponent

func apply_damage(raw_damage: int) -> int:
	if stats == null:
		return 0
	var final_damage := max(1, raw_damage - stats.defense)
	stats.hp = max(0, stats.hp - final_damage)
	hp_changed.emit(stats.hp, stats.max_hp)
	if stats.hp <= 0:
		died.emit()
	return final_damage
