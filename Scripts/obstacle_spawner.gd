extends Node

class_name Obstacle_Spawner

signal bird_crashed
signal bird_scored

var obstacle_pair_scene = preload("res://Scenes/obstacle_pair.tscn")

@export var obstacle_speed = -150.0
@onready var spawn_timer = $Spawn_Timer

func _ready():
    spawn_timer.timeout.connect(spawn_obstacle)
    spawn_timer.start()

func start_spawning_obstacle():
    pass

func spawn_obstacle():
    var obstacle = obstacle_pair_scene.instantiate() as ObstaclePair
    add_child(obstacle)
    
    var viewport_rect = get_viewport().get_camera_2d().get_viewport_rect()
    obstacle.positon.x = viewport_rect.end.x
    var half_height = viewport_rect.size.y / 2
    obstacle.position.y = randf_range(viewport_rect.size.y * 0.15 - half_height, viewport_rect.size.y * 0.65 - half_height)

    obstacle.bird_entered.connect(_on_bird_entered)
    obstacle.bird_scored.connect(_on_bird_scored)
    obstacle.set_speed(obstacle_speed)

func _on_bird_entered():
    emit_signal("bird_crashed")
    stop()
        
func _on_bird_scored():
    emit_signal("bird_scored")

func stop():
    spawn_timer.stop()
    for obstacle in get_children().filter(func (child): return child is ObstaclePair):
        (obstacle as ObstaclePair).speed = 0