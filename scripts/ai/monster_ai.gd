extends CharacterBody3D
class_name MonsterAI

@export var target: Node3D
@export var move_speed: float = 3.0
@export var attack_range: float = 1.8
@export var attack_cooldown: float = 1.2
@export var stats: StatsComponent
@export var damage_service: DamageService
@export var target_health: HealthComponent

var _cooldown_left := 0.0

func _physics_process(delta: float) -> void:
	if target == null:
		return
	_cooldown_left = max(0.0, _cooldown_left - delta)
	var dist := global_position.distance_to(target.global_position)
	if dist > attack_range:
		var dir := (target.global_position - global_position).normalized()
		velocity = Vector3(dir.x, 0, dir.z) * move_speed
		move_and_slide()
	elif _cooldown_left <= 0.0:
		damage_service.deal(stats, target_health)
		_cooldown_left = attack_cooldown
