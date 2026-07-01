class_name StateDepleted
extends _State

const SETTLE_SPEED_THRESHOLD := 20.0   
const SETTLE_FRAMES_REQUIRED := 30    

@onready var player: Player = owner

var settle_frames: int = 0
var _run_ended_emitted: bool = false


func enter(_previous_state: StringName = &"") -> void:
	settle_frames = 0
	_run_ended_emitted = false


func process_physics(_delta: float) -> void:
	if _run_ended_emitted:
		return

	if player.linear_velocity.length() < SETTLE_SPEED_THRESHOLD:
		settle_frames += 1
		if settle_frames >= SETTLE_FRAMES_REQUIRED:
			_run_ended_emitted = true
			EventBus.run_ended.emit(player.score.distance)
	else:
		settle_frames = 0
