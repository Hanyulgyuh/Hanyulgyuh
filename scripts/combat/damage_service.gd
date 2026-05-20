extends Node
class_name DamageService

func deal(attacker: StatsComponent, target: HealthComponent) -> int:
	if attacker == null or target == null:
		return 0
	return target.apply_damage(attacker.attack)
