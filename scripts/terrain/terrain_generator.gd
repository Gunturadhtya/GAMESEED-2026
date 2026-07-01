class_name TerrainGenerator
extends Node2D

@export var config: TerrainConfig
@export var chunk_scene: PackedScene
@export var player: Node2D

var noise: FastNoiseLite

var spawned_chunks: Dictionary = {}

const DESPAWN_MARGIN := 1


func _ready() -> void:
	noise = FastNoiseLite.new()
	noise.seed = config.seed_value if config.seed_value != 0 else randi()
	noise.frequency = 1.0
	_update_chunks()


func _process(_delta: float) -> void:
	_update_chunks()


func _chunk_index_for_x(world_x: float) -> int:
	return int(floor(world_x / config.chunk_width))


func _update_chunks() -> void:
	var center_index := _chunk_index_for_x(player.global_position.x)
	var min_needed := center_index - config.chunks_behind
	var max_needed := center_index + config.chunks_ahead

	for i in range(min_needed, max_needed + 1):
		if not spawned_chunks.has(i):
			_spawn_chunk(i)

	var to_remove: Array[int] = []
	for i in spawned_chunks.keys():
		if i < min_needed - DESPAWN_MARGIN or i > max_needed + DESPAWN_MARGIN:
			to_remove.append(i)
	for i in to_remove:
		spawned_chunks[i].queue_free()
		spawned_chunks.erase(i)


func _spawn_chunk(index: int) -> void:
	var world_start_x: float = index * config.chunk_width
	var chunk: TerrainChunk = chunk_scene.instantiate()
	add_child(chunk)
	chunk.global_position.x = world_start_x
	var difficulty_amplitude: float = clampf(
		config.base_amplitude + world_start_x * config.difficulty_ramp_per_meter,
		config.base_amplitude, config.max_amplitude
	)
	chunk.build(config, noise, world_start_x, difficulty_amplitude)
	spawned_chunks[index] = chunk
