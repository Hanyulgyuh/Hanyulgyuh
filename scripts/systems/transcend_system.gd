extends Node
class_name TranscendSystem

func can_transcend(level: int, level_cap: int) -> bool:
	return level >= level_cap and level_cap == 100

func apply_transcend(game_data: GameData) -> void:
	game_data.level_cap = 200
	game_data.transcend_unlocked = true
