extends Node
class_name TowerManager

@export var game_data: GameData

func enter_monster_tower() -> int:
	return game_data.current_floor

func clear_floor() -> void:
	game_data.current_floor += 1
	game_data.highest_floor = max(game_data.highest_floor, game_data.current_floor)
	if game_data.current_floor % 5 == 0:
		unlock_milestone_systems()

func unlock_milestone_systems() -> void:
	if game_data.current_floor >= 5:
		game_data.fusion_unlocked = true
	if game_data.current_floor >= 10:
		game_data.anvil_unlocked = true

func is_boss_floor(floor: int) -> bool:
	return floor % 5 == 0
