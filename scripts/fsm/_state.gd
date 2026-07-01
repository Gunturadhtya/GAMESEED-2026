class_name _State
extends Node

signal transition_requested(next_state_name: StringName)

var machine: _StateMachine

func enter(_previous_state: StringName = &"") -> void:
	pass

func exit(_next_state: StringName = &"") -> void:
	pass

func process_frame(_delta: float) -> void:
	pass

func process_physics(_delta: float) -> void:
	pass

func handle_input(_event: InputEvent) -> void:
	pass
