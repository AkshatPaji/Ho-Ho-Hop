extends Node2D

class_name MovingObstacle

signal bird_crashed
signal point_scored

var speed := 0.0

func set_speed(new_speed: float) -> void:
	speed = new_speed

func _process(delta: float) -> void:
	position.x += speed * delta

func _on_body_entered(_body: Node2D) -> void:
	bird_crashed.emit()

func _on_scored_body_entered(_body: Node2D) -> void:
	point_scored.emit()

func _on_visible_on_screen_notifier_2d_screen_exited() -> void:
	queue_free()
