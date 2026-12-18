extends Node

@onready var powerups_scnes : Array[PackedScene] = [
	preload("res://Scenes/PowerUps/healing_powerup.tscn"),
	preload("res://Scenes/PowerUps/paint_bucket_powerup.tscn")
]
@onready var spawn_area : Area2D = $SpawnAreaPowerUps
@onready var spawn_collision_shape : CollisionShape2D = $SpawnAreaPowerUps/CollisionShapePowerUps

func _on_spawn_timer_timeout() -> void:
	var rect : Rect2 = spawn_collision_shape.shape.get_rect()
	
	var x : int = randi_range(rect.position.x, rect.position.x + rect.size.x)
	var y : int = randi_range(rect.position.y, rect.position.y + rect.size.y)
	
	var rand_point : Vector2 = Vector2.ZERO + Vector2(x,y)
	
	var powerup : BasePowerup = powerups_scnes.pick_random().instantiate()
	powerup.global_position = rand_point
	powerup.color = GlobalColorPalette.get_random_color_value()
	
	
	get_tree().root.add_child(powerup)
