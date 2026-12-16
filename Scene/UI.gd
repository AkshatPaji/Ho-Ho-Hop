extends CanvasLayer

class_name UI

@onready var points_label: Label = $MarginContainer/PointsLabel
@onready var game_over_box: VBoxContainer = $GameOverBox

func _ready() -> void:
	update_points(0)
	game_over_box.hide()

func update_points(points: int) -> void:
	points_label.text = str(points)

func on_game_over() -> void:
	game_over_box.show()

func _on_restart_button_pressed() -> void:
	get_tree().reload_current_scene()
