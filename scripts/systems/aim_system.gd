class_name AimSystem
extends Node

@export var aim: AimComponent
@export var stats: PlayerStats
@export var nozzle_visual: Node2D   # presentation only — rotated to match aim_direction

func _process(delta: float) -> void:
	var input_dir := Input.get_axis(&"rotate_ccw", &"rotate_cw")
	if input_dir != 0.0:
		aim.aim_angle_deg = clampf(
			aim.aim_angle_deg + input_dir * stats.rotate_speed_deg * delta,
			stats.aim_min_deg, stats.aim_max_deg
		)
	aim.aim_direction = Vector2.RIGHT.rotated(deg_to_rad(aim.aim_angle_deg))
	if nozzle_visual:
		nozzle_visual.rotation = deg_to_rad(aim.aim_angle_deg) + PI
