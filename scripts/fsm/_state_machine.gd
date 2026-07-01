class_name _StateMachine
extends Node

signal state_changed(previous_name: StringName, next_name: StringName)

@export var initial_state: NodePath

var current_state: _State
var states: Dictionary = {}

func _ready() -> void:
	for child in get_children():
		if child is _State:
			states[StringName(child.name)] = child
			child.machine = self
			child.transition_requested.connect(_on_transition_requested)
	if initial_state != NodePath():
		transition_to(StringName(get_node(initial_state).name))

func transition_to(next_name: StringName) -> void:
	if not states.has(next_name):
		push_warning("Unknown state: %s" % next_name)
		return
	var previous_name: StringName = &""
	if current_state:
		previous_name = StringName(current_state.name)
		current_state.exit(next_name)
	current_state = states[next_name]
	current_state.enter(previous_name)
	state_changed.emit(previous_name, next_name)

func _process(delta: float) -> void:
	if current_state:
		current_state.process_frame(delta)

func _physics_process(delta: float) -> void:
	if current_state:
		current_state.process_physics(delta)

func _unhandled_input(event: InputEvent) -> void:
	if current_state:
		current_state.handle_input(event)

func _on_transition_requested(next_name: StringName) -> void:
	transition_to(next_name)
