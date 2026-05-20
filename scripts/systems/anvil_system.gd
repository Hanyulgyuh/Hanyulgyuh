extends Node
class_name AnvilSystem

func enhance_same_weapon(a: ItemData, b: ItemData) -> ItemData:
	if a.item_type != ItemData.ItemType.WEAPON or b.item_type != ItemData.ItemType.WEAPON:
		return null
	if a.id != b.id:
		return null
	var out := ItemData.new()
	out.id = a.id
	out.name = a.name
	out.item_type = a.item_type
	out.stars = min(6, a.stars + 1)
	out.power = a.power + 10
	return out
