extends Node

@export var win_lose_manager: Node

func _ready() -> void:
	EventBus.run_ended.connect(_on_run_ended)

func _on_run_ended(distance: float) -> void:
	var is_new_record := HighScoreManager.try_set_high_score(distance)
	var high_score := HighScoreManager.high_score

	win_lose_manager.game_lost()
	var lose_screen := get_tree().get_first_node_in_group(&"lose_screen")
	if lose_screen:
		lose_screen.show_results(distance, high_score, is_new_record)
