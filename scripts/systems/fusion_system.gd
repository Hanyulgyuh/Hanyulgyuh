extends Node
class_name FusionSystem

var recipe_book: Dictionary = {}

func fuse(left: ItemData, right: ItemData) -> ItemData:
	var key := "%s+%s" % [left.id, right.id]
	if recipe_book.has(key):
		return recipe_book[key]
	var result := ItemData.new()
	result.id = "fusion_%s_%s" % [left.id, right.id]
	result.name = "융합 결과"
	result.item_type = left.item_type
	result.power = left.power + right.power + 5
	recipe_book[key] = result
	return result
