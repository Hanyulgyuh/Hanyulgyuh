extends Node
class_name DropService

func generate_drop_count() -> int:
	return 4 if randf() < 0.25 else 3
