extends Node

class_name TreeSpawner

signal bird_crashed

const TREE_OBSTACLE_SCENE := preload("res://Scene/tree_obstacle.tscn")

@export var player_clearance := 60.0

var spawning_enabled := false

@onready var ice_spawner: IceSpawner = $"../IceSpawner"
@onready var ground_collision: CollisionShape2D = $"../Ground/Ground1/CollisionShape2D"

func _ready() -> void:
	ice_spawner.obstacle_spawned.connect(_spawn_tree)

func start_spawning() -> void:
	spawning_enabled = true

func stop() -> void:
	spawning_enabled = false
	for obstacle in get_children().filter(func(child): return child is MovingObstacle):
		(obstacle as MovingObstacle).set_speed(0.0)

func _spawn_tree(spawn_x: float, ice_bottom_global_y: float, speed: float) -> void:
	if not spawning_enabled:
		return
	var tree := TREE_OBSTACLE_SCENE.instantiate() as MovingObstacle
	add_child(tree)
	tree.global_position = Vector2(spawn_x, 0.0)
	var tree_area := tree.get_node("Tree") as Area2D
	var tree_sprite := tree.get_node("Tree/TreeSprite") as Sprite2D
	var tree_collision := tree.get_node("Tree/CollisionShape2D") as CollisionShape2D
	var tree_shape := tree_collision.shape as ConvexPolygonShape2D
	var ground_shape := ground_collision.shape as RectangleShape2D
	var ground_surface_y := ground_collision.global_position.y - ground_shape.size.y / 2.0
	var sprite_height := tree_sprite.texture.get_height() * tree_sprite.scale.y
	var sprite_bottom := tree_sprite.position.y + sprite_height / 2.0
	var collision_top := tree_collision.position.y
	for point in tree_shape.points:
		collision_top = minf(collision_top, tree_collision.position.y + point.y)
	var available_height := ground_surface_y - (ice_bottom_global_y + player_clearance)
	var tree_scale := clampf(available_height / (sprite_bottom - collision_top), 0.05, 1.0)
	tree_area.scale = Vector2.ONE * tree_scale
	tree_area.position.y = ground_surface_y - tree.global_position.y - sprite_bottom * tree_scale
	tree.set_speed(speed)
	tree.bird_crashed.connect(_on_bird_crashed)

func _on_bird_crashed() -> void:
	bird_crashed.emit()
	stop()
