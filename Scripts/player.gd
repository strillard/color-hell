extends CharacterBody2D

class_name Player

signal player_damaged
signal player_color_changed
signal player_healed
signal player_xp_changed
signal player_level_changed
signal player_death

@export var base_health : float = 100
@export var base_speed : float = 100
@export var acceleration_speed : float = 0.4
@export var stop_speed : float = 0.3
@export var base_shoot_rate : float = 0.4
@export var base_number_of_pellets_shotgun : int = 6
@export var base_shoot_rate_shotgun : float = 1
@export var pellets_speed_min : int = 150
@export var pellets_speed_max : int = 250
@export var base_shotgun_spread_angle : int = 15
@export var base_shoot_rate_smg : float = 0.10
@export var smg_spread_angle : int = 10
@export var base_bullet_damage : float = 2.0
@export var base_shotgun_bullet_damage : float = 0.3
@export var base_smg_bullet_damage : float = 0.5
@export var base_sniper_bullet_damage : float = 5.0
@export var can_bounce_bullet : bool = false
@export var sniper_bullet_speed : float = 500.0
@export var base_shoot_rate_sniper : float = 2.0
@export var bullet_speed : float = 200.0
@export var base_xp_level_requirement : float = 15.0
@export var xp_level_requirement_multiplier : float = 1.2

@onready var shoot_rate_sniper : float = base_shoot_rate_sniper
@onready var sniper_bullet_damage : float = base_sniper_bullet_damage
@onready var bullet_damage : float = base_bullet_damage
@onready var shotgun_bullet_damage : float = base_shotgun_bullet_damage
@onready var smg_bullet_damage : float = base_smg_bullet_damage
@onready var shoot_rate : float = base_shoot_rate
@onready var shoot_rate_smg : float = base_shoot_rate_smg
@onready var shotgun_spread_angle : int = base_shotgun_spread_angle
@onready var shoot_rate_shotgun : float = base_shoot_rate_shotgun
@onready var number_of_pellets_shotgun : int = base_number_of_pellets_shotgun
@onready var max_health : float = base_health
@onready var current_speed : float = base_speed
@onready var current_health : float = max_health
@onready var marker : Marker2D = $Marker
@onready var bullet_pool : NodePool = $PlayerBulletPool
@onready var shotgun_bullet_pool : NodePool = $PlayerShotgunBulletPool
@onready var smg_bullet_pool : NodePool = $PlayerSmgBulletPool

var xp : int = 0
var xp_level : int = 1

var current_color : GlobalColorPalette.Couleur:
	set(value):
		current_color = value
		$MeshInstance2D.self_modulate = GlobalColorPalette.get_color(current_color)
		player_color_changed.emit()

var score : float = 0

var last_shoot_time : float
var move_input : Vector2

func _ready() -> void:
	$MeshInstance2D.self_modulate = GlobalColorPalette.get_color(current_color)

	var xp_nodes : Array[Node] = get_tree().get_nodes_in_group("Xp")
	if !xp_nodes.is_empty():
		for xp_node in xp_nodes:
			xp_node.queue_free()
	
func _physics_process(delta: float) -> void:
	#creation d'un vecteur de direction en fonction des actions pressées
	move_input = Input.get_vector("move_left", "move_right", "move_up", "move_down")
	
	#mouvements plus smooth
	if move_input.length() > 0:
		velocity = velocity.lerp(move_input * current_speed, acceleration_speed)
	else:
		velocity = velocity.lerp(Vector2.ZERO, stop_speed)
	
	move_and_slide()
	
func _process(delta: float) -> void:
	shoot()
	if Input.is_action_pressed("swap_color_1"):
			current_color = GlobalColorPalette.Couleur.ROUGE
	elif Input.is_action_pressed("swap_color_2"):
			current_color = GlobalColorPalette.Couleur.BLEU
	elif Input.is_action_pressed("swap_color_3"):
			current_color = GlobalColorPalette.Couleur.JAUNE
	elif Input.is_action_pressed("swap_color_4"):
			current_color = GlobalColorPalette.Couleur.VERT
			
			
	
func shoot() -> void:
	var target = Global.find_closest_ennemy(global_position, $ShootRange)
	if not target:
		return
		
	match current_color:
		GlobalColorPalette.Couleur.ROUGE:
			if Time.get_unix_time_from_system() - last_shoot_time > shoot_rate_shotgun:
				shoot_shotgun(target)
		GlobalColorPalette.Couleur.BLEU:
			if Time.get_unix_time_from_system() - last_shoot_time > shoot_rate:
				shoot_pistol(target)
		GlobalColorPalette.Couleur.JAUNE:
			if Time.get_unix_time_from_system() - last_shoot_time > shoot_rate_smg:
				shoot_smg(target)
		GlobalColorPalette.Couleur.VERT:
			if Time.get_unix_time_from_system() - last_shoot_time > shoot_rate_sniper:
				shoot_sniper(target)
		
		
	
func shoot_sniper(target : BaseEnemy) -> void:
	var bullet : BaseBullet = bullet_pool.spawn()
	bullet.global_position = marker.global_position
	bullet.current_color = current_color
	bullet.damage = sniper_bullet_damage
	bullet.can_bounce = can_bounce_bullet
	bullet.speed = sniper_bullet_speed

	var dir : Vector2 = marker.global_position.direction_to(target.global_position)
	bullet.move_direction = dir
	last_shoot_time = Time.get_unix_time_from_system()

	$"../Camera2D".add_trauma(0.25)

func shoot_pistol(target : BaseEnemy) -> void:
	var bullet : BaseBullet = bullet_pool.spawn()
	bullet.global_position = marker.global_position
	bullet.current_color = current_color
	bullet.damage = bullet_damage
	bullet.can_bounce = can_bounce_bullet
	bullet.speed = bullet_speed
	
	var dir : Vector2 = marker.global_position.direction_to(target.global_position)
	bullet.move_direction = dir
	last_shoot_time = Time.get_unix_time_from_system()

	$"../Camera2D".add_trauma(0.12)
	
func shoot_shotgun(target : BaseEnemy) -> void:
	var bullets : Array = []
	for i in number_of_pellets_shotgun:
		var bullet : BaseBullet = shotgun_bullet_pool.spawn()
		bullet.current_color = current_color
		bullet.global_position = marker.global_position
		bullet.damage = shotgun_bullet_damage
		bullet.can_bounce = can_bounce_bullet
		bullet.speed = randf_range(pellets_speed_min, pellets_speed_max)	
		var dir : Vector2 = marker.global_position.direction_to(target.global_position)
		dir = dir.rotated(deg_to_rad(randi_range(-shotgun_spread_angle, shotgun_spread_angle)))
		bullet.move_direction = dir
		bullets.append(bullet)
	last_shoot_time = Time.get_unix_time_from_system()
	$"../Camera2D".add_trauma(0.2)
	

func shoot_smg(target : BaseEnemy) -> void:
	var bullet : BaseBullet = smg_bullet_pool.spawn()
	bullet.global_position = marker.global_position
	bullet.current_color = current_color
	bullet.can_bounce = can_bounce_bullet
	bullet.damage = smg_bullet_damage
	bullet.speed = bullet_speed
	var dir : Vector2 = marker.global_position.direction_to(target.global_position)
	dir = dir.rotated(deg_to_rad(randi_range(-smg_spread_angle, smg_spread_angle)))
	bullet.move_direction = dir
	last_shoot_time = Time.get_unix_time_from_system()
	$"../Camera2D".add_trauma(0.05)
	
func take_damage(damage : int):
	current_health -= damage
	player_damaged.emit()
	if current_health <= 0:
		player_death.emit()
		hide()
		get_tree().paused = true

func heal(healing : int):
	current_health = min(current_health + healing, max_health)
	player_healed.emit()
	
func gain_xp(_xp : int):
	xp += _xp

	while xp >= get_xp_requirement(xp_level):
		xp -= get_xp_requirement(xp_level)
		level_up()

	player_xp_changed.emit()

func get_xp_requirement(level : int) -> int:
	return int(base_xp_level_requirement * pow(xp_level_requirement_multiplier, level - 1))
	
func level_up():
	xp_level += 1
	player_level_changed.emit()
	
