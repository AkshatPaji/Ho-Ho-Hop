extends Node

class_name Fade

@onready var animation_player: AnimationPlayer = $AnimationPlayer

func play() -> void:
	animation_player.play("fade")

func _on_animation_player_animation_finished(animation_name: StringName) -> void:
	if animation_name == &"fade":
		queue_free()
