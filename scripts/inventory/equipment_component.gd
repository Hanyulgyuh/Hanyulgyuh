extends Node
class_name EquipmentComponent

var equipped := {
	"helmet": null,
	"armor": null,
	"pants": null,
	"boots": null,
	"weapon": null,
	"shield": null,
	"ring": null,
	"necklace": null,
}

func equip(slot_name: String, item: ItemData) -> ItemData:
	var prev: ItemData = equipped.get(slot_name)
	equipped[slot_name] = item
	return prev
