extends Node
class_name InventoryComponent

const MAX_SLOTS := 64
var slots: Array[ItemData] = []

func _ready() -> void:
	slots.resize(MAX_SLOTS)

func add_item(item: ItemData) -> bool:
	for i in slots.size():
		if slots[i] == null:
			slots[i] = item
			return true
	return false

func remove_item(index: int) -> ItemData:
	if index < 0 or index >= slots.size():
		return null
	var item := slots[index]
	slots[index] = null
	return item
