extends Node

class_name IceSpawner

signal bird_crashed
signal point_scored
signal obstacle_spawned(spawn_x: float, ice_bottom_global_y: float, speed: float)

const ICE_OBSTACLE_SCENE := preload("res://Scene/ice_obstacle.tscn")

@export var obstacle_speed := -150.0
@export var min_obstacle_size := 0.75
@export var max_obstacle_size := 1.25

@onready var spawn_timer: Timer = $SpawnTimer

func _ready() -> void:
	spawn_timer.timeout.connect(_spawn_ice)

func start_spawning() -> void:
	spawn_timer.start()

func stop() -> void:
	spawn_timer.stop()
	for obstacle in get_children().filter(func(child): return child is MovingObstacle):
		(obstacle as MovingObstacle).set_speed(0.0)

func _spawn_ice() -> void:
	var camera := get_viewport().get_camera_2d()
	if camera == null:
		return
	var viewport_rect := camera.get_viewport_rect()
	var spawn_x := viewport_rect.end.x
	var size_multiplier := randf_range(min_obstacle_size, max_obstacle_size)
	var ice := ICE_OBSTACLE_SCENE.instantiate() as MovingObstacle
	add_child(ice)
	ice.global_position = Vector2(spawn_x, 0.0)
	var ice_area := ice.get_node("Ice") as Area2D
	ice_area.scale *= size_multiplier
	var ice_sprite := ice.get_node("Ice/IceSprite") as Sprite2D
	var sprite_bottom := Vector2(0.0, ice_sprite.texture.get_height() * ice_sprite.scale.y / 2.0)
	var ice_bottom_y := ice.to_local(ice_sprite.to_global(sprite_bottom)).y
	ice.set_speed(obstacle_speed)
	ice.bird_crashed.connect(_on_bird_crashed)
	ice.point_scored.connect(_on_point_scored)
	obstacle_spawned.emit(ice.global_position.x, ice.to_global(Vector2(0.0, ice_bottom_y)).y, obstacle_speed)

func _on_bird_crashed() -> void:
	bird_crashed.emit()
	stop()

func _on_point_scored() -> void:
	point_scored.emit()
