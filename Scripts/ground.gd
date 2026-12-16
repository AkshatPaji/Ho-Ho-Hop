extends Node2D

class_name Ground

signal bird_crashed

@export var speed := -150.0

@onready var ground1: Area2D = $Ground1
@onready var ground2: Area2D = $Ground2
@onready var ground_width: float = $Ground1/Sprite1.texture.get_width()

func _ready() -> void:
	ground2.global_position.x = ground1.global_position.x + ground_width

func _process(delta: float) -> void:
	if is_zero_approx(speed):
		return
	ground1.global_position.x += speed * delta
	ground2.global_position.x += speed * delta
	if ground1.global_position.x <= -ground_width:
		ground1.global_position.x = ground2.global_position.x + ground_width
	if ground2.global_position.x <= -ground_width:
		ground2.global_position.x = ground1.global_position.x + ground_width

func _on_body_entered(body: Node2D) -> void:
	if not body is Bird:
		return
	bird_crashed.emit()
	stop()
	body.stop()

func stop() -> void:
	speed = 0.0
