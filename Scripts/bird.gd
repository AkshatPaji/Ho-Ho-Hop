extends CharacterBody2D

class_name Bird

@export var gravity = 900.0
@export var jump_force = -300.0
@export var roation_speed = 2.0

@export var animation_player: AnimationPlayer

var is_started = false
var max_speed = 400.0
var should_process_input = true

func _ready():
	velocity = Vector2.ZERO
	animation_player.play("Idle")

func _physics_process(delta):
	if Input.is_action_just_pressed("Hop") && should_process_input:
		if not is_started:
			animation_player.play("Flap_Wings")
			is_started = true
		hop()

	if not is_started:
		return

	velocity.y += gravity * delta

	if velocity.y > max_speed:
		velocity.y = max_speed

	move_and_collide(velocity * delta)

	rotate_bird()

func hop():
	velocity.y = jump_force
	rotation = deg_to_rad(-30)

func rotate_bird():
	if velocity.y > 0 && rad_to_deg(rotation) < 90:
		rotation += roation_speed * deg_to_rad(1)
	elif velocity.y < 0 && rad_to_deg(rotation) > - 30:
		rotation += roation_speed * deg_to_rad(1)

func stop():
	animation_player.stop()
	gravity = 0
	velocity = Vector2.ZERO
	should_process_input = false