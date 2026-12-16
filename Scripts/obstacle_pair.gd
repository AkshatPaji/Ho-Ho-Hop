extends Node2D

class_name ObstaclePair

signal bird_entered
signal bird_scored

var speed = 0

func set_speed(new_speed):
    speed = new_speed

func _process(delta):
    position.x += speed * delta

func _on_body_entered(body):
    emit_signal("bird_entered")

func _on_bird_scored(body):
    emit_signal("bird_scored")

func _on_visible_on_screen_notifier_2d_screen_exited() -> void:
	queue_free()
