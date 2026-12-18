extends CharacterBody2D

class_name Xp

@export var speed : float = 150
@export var acceleration_speed : float = 800 #pixel par sec

@onready var player : CharacterBody2D = get_tree().get_first_node_in_group("Player")

var value : int
var color : GlobalColorPalette.Couleur
var move_direction : Vector2
var is_player_in_range : bool = false

func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.is_in_group("Player"):
		body.gain_xp(value)
		queue_free()
		
func _physics_process(delta: float) -> void:
	if is_player_in_range:
		var dir = global_position.direction_to(player.global_position)
		var distance = global_position.distance_to(player.global_position)

		var desired_velocity = dir * speed #acceleration
		var steering = desired_velocity - velocity

		#limite l’accélération (évite saccade dans le mouvements)
		steering = steering.limit_length(acceleration_speed * delta)
		velocity += steering

		move_and_slide()

func _on_moving_range_body_entered(body: Node2D) -> void:
	if body.is_in_group("Player"):
		is_player_in_range = true

func _on_moving_range_body_exited(body: Node2D) -> void:
	pass
