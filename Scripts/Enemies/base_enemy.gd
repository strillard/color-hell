extends CharacterBody2D

class_name BaseEnemy

signal enemie_died

@export var damage : float = 10.0
@export var max_health : float = 5.0
@export var max_speed : float = 150
@export var acceleration : float = 10
@export var drag : float = 0.9
@export var avoidance_range : float = 40
@export var stop_range : float = 20 #distance max du joueur, empeche l'ennemie de se coller au joueur
@export var damage_multiplier_wrong_color : float = 0.3
@export var score : int = 5
@export var damage_rate : float = 1 #cooldown avant chaques attaques
@export var xp_drop : int = 2

var last_damage_time : float
var current_color : GlobalColorPalette.Couleur

@onready var avoidance_ray : RayCast2D = $AvoidanceRay
@onready var death_particles : PackedScene = preload("res://Scenes/death_particles.tscn")
@onready var player : CharacterBody2D = get_tree().get_first_node_in_group("Player")
@onready var sprite : Sprite2D = $Sprite
@onready var current_health : float = max_health
@onready var xp_scene : PackedScene = preload("res://Scenes/PowerUps/xp.tscn")

var player_dist : float
var player_dir : Vector2
var part : CPUParticles2D

func _process(delta: float) -> void:
	player_dist = global_position.distance_to(player.global_position)
	player_dir = global_position.direction_to(player.global_position)
	
	modulate = GlobalColorPalette.get_color(current_color)

	
func _physics_process(delta: float) -> void:
	var move_dir = player_dir
	var local_avoidance = handle_avoidance()
	
	if local_avoidance.length() > 0:
		move_dir = local_avoidance
	
	if velocity.length() < max_speed and player_dist > stop_range:
		velocity += move_dir * acceleration
	else:
		velocity *= drag
	
	move_and_slide()
	
	for i in get_slide_collision_count():
		var collision = get_slide_collision(i)
		if collision.get_collider().is_in_group("Player"):
			take_damage(max_health, current_color)
			collision.get_collider().take_damage(damage)
			# if Time.get_unix_time_from_system() - last_damage_time > damage_rate:
			# 	collision.get_collider().take_damage(damage)
			# 	last_damage_time = Time.get_unix_time_from_system()

	
func handle_avoidance() -> Vector2:
	#retourne un vector qui est dans la direction a aller pour 
	#eviter l'obstacle
	avoidance_ray.target_position = to_local(player.global_position).normalized()
	avoidance_ray.target_position *= avoidance_range
	
	if not avoidance_ray.is_colliding():
		return Vector2.ZERO
	
	var obstacle = avoidance_ray.get_collider()
	
	if obstacle == player:
		return Vector2.ZERO
	
	var obstacle_point = avoidance_ray.get_collision_point()
	var obstacle_dir = global_position.direction_to(obstacle_point)
	
	return Vector2(-obstacle_dir.y, obstacle_dir.x)

func take_damage(damage : float, color : GlobalColorPalette.Couleur) -> void:
	
	if current_color == color:
		current_health -= damage
	else:
		current_health -= damage * damage_multiplier_wrong_color
		
	if current_health <= 0:
		part = death_particles.instantiate()
		get_parent().add_child(part)
		part.emitting = true
		part.color = GlobalColorPalette.get_color(current_color)
		part.global_position = global_position
		part.connect("finished", _on_particle_finished)
		player.score += score
		var xp : Xp = xp_scene.instantiate()
		xp.color = current_color
		xp.modulate = GlobalColorPalette.get_color(current_color)
		xp.global_position = global_position + Vector2(randf_range(-5,5), randf_range(-5,5))
		xp.value = xp_drop
		get_tree().root.add_child(xp)
		enemie_died.emit()
		visible = false

func _on_visibility_changed() -> void:
	if visible:
		set_physics_process(true)
		set_process(true)
		current_health = max_health
	else:
		set_physics_process(false)
		set_process(false)
		global_position = Vector2(0,99999)

func _on_particle_finished():
	if part:
		part.queue_free()
