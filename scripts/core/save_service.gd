extends Node
class_name SaveService

const SAVE_PATH := "user://save_game.tres"

func save_game(data: GameData) -> void:
	ResourceSaver.save(data, SAVE_PATH)

func load_or_create() -> GameData:
	if ResourceLoader.exists(SAVE_PATH):
		return ResourceLoader.load(SAVE_PATH) as GameData
	return GameData.new()
