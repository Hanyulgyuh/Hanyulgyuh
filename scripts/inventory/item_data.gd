extends Resource
class_name ItemData

enum ItemType { HELMET, ARMOR, PANTS, BOOTS, WEAPON, SHIELD, RING, NECKLACE, POTION_HP, POTION_MP, POTION_ATK, POTION_DEF }

@export var id: String
@export var name: String
@export var item_type: ItemType
@export var power: int = 0
@export var stars: int = 1
