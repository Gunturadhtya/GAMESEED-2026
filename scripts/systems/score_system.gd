class_name ScoreSystem
extends Node

@export var score: ScoreComponent
@export var body: RigidBody2D

func _ready() -> void:
	score.start_x = body.global_position.x

func _process(_delta: float) -> void:
	var new_distance := maxf(body.global_position.x - score.start_x, score.distance)
	if new_distance != score.distance:
		score.distance = new_distance
		score.score_changed.emit(score.distance)
