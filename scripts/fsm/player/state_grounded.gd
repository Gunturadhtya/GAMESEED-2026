class_name StateGrounded
extends _State

@onready var player: Player = owner


func enter(_previous_state: StringName = &"") -> void:
	pass


func process_physics(_delta: float) -> void:
	if not player.grounded.is_grounded:
		transition_requested.emit(&"Airborne")
		return
	if player.fuel.current <= 0.0:
		transition_requested.emit(&"Depleted")


func handle_input(event: InputEvent) -> void:
	if event.is_action_pressed(&"fire_gas"):
		player.thrust_system.try_fire()
