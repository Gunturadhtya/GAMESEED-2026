extends CanvasLayer

signal restart_pressed
signal main_menu_pressed

@onready var distance_label: Label = $Control/DistanceLabel
@onready var high_score_label: Label = $Control/HighScoreLabel
@onready var new_record_label: Label = $Control/NewRecordLabel
@onready var retry_button: Button = $Control/RetryButton
@onready var menu_button: Button = $Control/MenuButton

func _ready() -> void:
	add_to_group(&"lose_screen")
	new_record_label.visible = false
	retry_button.pressed.connect(func(): restart_pressed.emit())
	menu_button.pressed.connect(func(): main_menu_pressed.emit())

func show_results(distance: float, high_score: float, is_new_record: bool) -> void:
	distance_label.text = "Distance: %.0f" % distance
	high_score_label.text = "Best: %.0f" % high_score
	new_record_label.visible = is_new_record
