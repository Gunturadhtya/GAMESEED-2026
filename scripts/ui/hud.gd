extends CanvasLayer

@export var player: Player

@onready var fuel_bar: ProgressBar = $FuelBar
@onready var score_label: Label = $ScoreLabel


func _ready() -> void:
	if player.fuel:
		player.fuel.fuel_changed.connect(_on_fuel_changed)
		fuel_bar.max_value = player.fuel.max
		fuel_bar.value = player.fuel.current
	else:
		push_warning("HUD: fuel not assigned")

	if player.score:
		player.score.score_changed.connect(_on_score_changed)
		score_label.text = "Distance: 0"
	else:
		push_warning("HUD: score not assigned")


func _on_fuel_changed(current: float, max_value: float) -> void:
	fuel_bar.max_value = max_value
	fuel_bar.value = current


func _on_score_changed(distance: float) -> void:
	score_label.text = "Distance: %.0f" % distance
