extends Node

@export var enemy_pool : Node
@onready var spawn_locations = $SpawnLocations
@onready var spawn_timer = $SpawnTimer

@export var start_enemies_per_second : float = 0.25
@export var enemies_per_second_increase_rate : float = 0.0025

@onready var enemies_per_second : float = start_enemies_per_second
var spawn_rate : float = 1.0 / start_enemies_per_second

func _ready() -> void:
	
	_on_spawn_timer_timeout()

func _on_spawn_timer_timeout() -> void:
	var enemy : BaseEnemy = enemy_pool.spawn()
	
	$SpawnLocations/PathFollow2D.progress_ratio = randf()
	enemy.global_position = $SpawnLocations/PathFollow2D.global_position
	enemy.current_color = GlobalColorPalette.get_random_color_value()
	
	#reconnecte le signal enemie_died avec l'ennemie car le signal est deco 
	#quand l'ennemie meurt
	if not enemy.is_connected("enemie_died", Callable($"../UI", "_on_enemie_died")):
		enemy.connect("enemie_died", Callable($"../UI", "_on_enemie_died"))
	
	enemies_per_second = enemies_per_second + enemies_per_second_increase_rate
	spawn_rate = 1.0 / enemies_per_second
	spawn_timer.start(spawn_rate)	
	
