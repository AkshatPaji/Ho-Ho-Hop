extends Node

enum GameState { IDLE, RUNNING, ENDED }

var game_state := GameState.IDLE
var points := 0

@onready var ice_spawner: IceSpawner = $"../IceSpawner"
@onready var tree_spawner: TreeSpawner = $"../TreeSpawner"
@onready var bird: Bird = $"../Bird"
@onready var ground: Ground = $"../Ground"
@onready var fade: Fade = $"../Fade"
@onready var ui: UI = $"../UI"

func _ready() -> void:
	bird.game_started.connect(_on_game_started)
	bird.bird_crashed.connect(end_game)
	ice_spawner.bird_crashed.connect(end_game)
	tree_spawner.bird_crashed.connect(end_game)
	ground.bird_crashed.connect(end_game)
	ice_spawner.point_scored.connect(_on_point_scored)

func _on_game_started() -> void:
	if game_state != GameState.IDLE:
		return
	game_state = GameState.RUNNING
	ice_spawner.start_spawning()
	tree_spawner.start_spawning()

func end_game() -> void:
	if game_state == GameState.ENDED:
		return
	game_state = GameState.ENDED
	fade.play()
	bird.kill()
	ice_spawner.stop()
	tree_spawner.stop()
	ground.stop()
	ui.on_game_over()

func _on_point_scored() -> void:
	if game_state != GameState.RUNNING:
		return
	points += 1
	ui.update_points(points)
