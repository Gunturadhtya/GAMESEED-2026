class_name TerrainChunk
extends Node2D

@onready var line: Line2D = $Line2D
@onready var collision_polygon: CollisionPolygon2D = $StaticBody2D/CollisionPolygon2D

func build(config: TerrainConfig, noise: FastNoiseLite, world_start_x: float, difficulty_amplitude: float) -> void:
	var points: PackedVector2Array = []
	var steps := int(config.chunk_width / config.chunk_point_spacing)
	for i in range(steps + 1):
		var local_x := i * config.chunk_point_spacing
		var world_x := world_start_x + local_x
		var noise_val := noise.get_noise_1d(world_x * config.noise_frequency)
		var y := noise_val * difficulty_amplitude
		points.append(Vector2(local_x, y))
	line.points = points
	var polygon_points := points.duplicate()
	polygon_points.append(Vector2(points[-1].x, 2000.0))
	polygon_points.append(Vector2(points[0].x, 2000.0))
	collision_polygon.polygon = polygon_points
