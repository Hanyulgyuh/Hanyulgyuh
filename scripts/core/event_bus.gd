extends Node
class_name EventBus

signal tower_selected(tower_type: String)
signal floor_changed(floor: int)
signal monster_defeated(monster_id: String, floor: int)
signal player_died(saved_floor: int)
signal inventory_changed()
signal equipment_changed()
signal system_unlocked(system_name: String)
