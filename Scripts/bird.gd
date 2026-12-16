extends CharacterBody2D

class_name Bird

signal game_started
signal bird_crashed

@export var gravity := 900.0
@export var jump_force := -300.0
@export var max_fall_speed := 400.0

@onready var animation_player: AnimationPlayer = $AnimationPlayer

var is_started := false
var should_process_input := true
var has_crashed := false

func _ready() -> void:
	velocity = Vector2.ZERO
	animation_player.play("idle")

func _physics_process(delta: float) -> void:
	if should_process_input and Input.is_action_just_pressed("jump"):
		_flap()
	if not is_started:
		return
	velocity.y = minf(velocity.y + gravity * delta, max_fall_speed)
	move_and_collide(velocity * delta)
	_rotate_bird()
	_check_ceiling()

func _unhandled_input(event: InputEvent) -> void:
	if not should_process_input:
		return
	if event is InputEventScreenTouch and event.pressed:
		_flap()
		get_viewport().set_input_as_handled()
	elif event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		_flap()
		get_viewport().set_input_as_handled()

func _flap() -> void:
	if not should_process_input:
		return
	if not is_started:
		is_started = true
		game_started.emit()
		animation_player.play("flap_wings")
	jump()

func jump() -> void:
	velocity.y = jump_force
	rotation = deg_to_rad(-30.0)

func _rotate_bird() -> void:
	if velocity.y > 0.0 and rad_to_deg(rotation) < 90.0:
		rotation = minf(rotation + deg_to_rad(2.0), deg_to_rad(90.0))
	elif velocity.y < 0.0 and rad_to_deg(rotation) > -30.0:
		rotation = maxf(rotation - deg_to_rad(2.0), deg_to_rad(-30.0))

func _check_ceiling() -> void:
	var camera := get_viewport().get_camera_2d()
	if camera == null:
		return
	var screen_top := camera.get_screen_center_position().y - get_viewport_rect().size.y / 2.0
	if global_position.y <= screen_top + 14.0 and not has_crashed:
		has_crashed = true
		bird_crashed.emit()

func kill() -> void:
	should_process_input = false
	has_crashed = true

func stop() -> void:
	should_process_input = false
	is_started = false
	velocity = Vector2.ZERO
	animation_player.stop()
