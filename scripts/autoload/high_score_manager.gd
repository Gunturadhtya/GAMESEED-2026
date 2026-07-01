extends Node

const SAVE_PATH := "user://save_data.cfg"
var high_score: float = 0.0

func _ready() -> void:
	_load()

func try_set_high_score(value: float) -> bool:
	if value > high_score:
		high_score = value
		_save()
		return true
	return false

func _load() -> void:
	var cfg := ConfigFile.new()
	if cfg.load(SAVE_PATH) == OK:
		high_score = cfg.get_value("scores", "high_score", 0.0)

func _save() -> void:
	var cfg := ConfigFile.new()
	cfg.set_value("scores", "high_score", high_score)
	var err := cfg.save(SAVE_PATH)
	if err != OK:
		push_warning("Failed to save high score: %s" % err)
