class_name ThrustSystem
extends Node

@export var thrust: ThrustComponent
@export var fuel_system: FuelSystem
@export var fuel: FuelComponent
@export var aim: AimComponent
@export var stats: PlayerStats
@export var body: RigidBody2D

func _process(delta: float) -> void:
	if thrust.cooldown_timer > 0.0:
		thrust.cooldown_timer = max(thrust.cooldown_timer - delta, 0.0)

func can_fire() -> bool:
	return thrust.cooldown_timer <= 0.0 and fuel.current > 0.0

func try_fire() -> bool:
	if not can_fire():
		return false
	if not fuel_system.consume(stats.fuel_per_shot):
		return false
	body.apply_impulse(aim.aim_direction.normalized() * stats.thrust_force, Vector2.ZERO)
	thrust.cooldown_timer = stats.cooldown_time
	return true
