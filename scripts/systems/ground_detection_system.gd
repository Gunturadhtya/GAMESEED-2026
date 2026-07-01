class_name GroundDetectionSystem
extends Node

@export var grounded: GroundedComponent
@export var raycast: RayCast2D

func _physics_process(_delta: float) -> void:
	var now_grounded := raycast.is_colliding()
	if now_grounded != grounded.is_grounded:
		grounded.is_grounded = now_grounded
		grounded.grounded_changed.emit(now_grounded)
