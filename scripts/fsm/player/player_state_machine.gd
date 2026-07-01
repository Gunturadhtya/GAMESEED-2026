class_name PlayerStateMachine
extends _StateMachine

@onready var player: Player = owner


func get_current_state_name() -> StringName:
	if current_state:
		return StringName(current_state.name)
	return &""

func reset_to_grounded() -> void:
	transition_to(&"Grounded")
