extends Node2D

class_name Ground

signal bird_crashed()

@export var speed: float = -150.0

@onready var sprite1 = $Ground1/Sprite2D
@onready var sprite2 = $Ground2/Sprite2D

func _ready():
	sprite2.global_position.x = sprite1.global_position.x + sprite1.texture.get_size().x

func _process(delta):
	sprite1.global_position.x += speed * delta
	sprite2.global_position.x += speed * delta

	if sprite1.global_position.x <= -sprite1.texture.get_size().x:
		sprite1.global_position.x = sprite2.global_position.x + sprite2.texture.get_size().x
		
	if sprite2.global_position.x <= -sprite2.texture.get_size().x:
		sprite2.global_position.x = sprite1.global_position.x + sprite1.texture.get_size().x

func _on_body_entered(body):
	if not body is Bird:
		return

	emit_signal("bird_crashed")
	stop()
	body.stop()

func stop():
	speed = 0
