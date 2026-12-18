extends Area2D

class_name BaseBullet

@export var speed : float = 200.0
@export var owner_group : String
@onready var base_damage : float = 1

@onready var bounce_angle : int = 70
@onready var destroy_timer : Timer = $DestroyTimer
@onready var damage : float = base_damage

var current_color : GlobalColorPalette.Couleur = GlobalColorPalette.Couleur.ROUGE
var move_direction : Vector2 
var can_bounce : bool = false

func _process(delta: float) -> void:
	translate(move_direction * speed * delta)
	
	modulate = GlobalColorPalette.get_color(current_color)
	
	rotation = move_direction.angle()

func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group(owner_group):
		return #on ne fait rien si la balle touche qqch du meme type que le lanceur

	if body.has_method("take_damage"):
		body.take_damage(damage, current_color)
		
	if can_bounce:
		var closest_enemy : BaseEnemy = Global.find_closest_ennemy(global_position, $BounceRange, body)
		if closest_enemy:
			move_direction = global_position.direction_to(closest_enemy.global_position)
		else:
			move_direction = move_direction.rotated(deg_to_rad(randi_range(-bounce_angle, bounce_angle)))
	
		can_bounce = false
	else:
		visible = false
	

func _on_destroy_timer_timeout() -> void:
	visible = false


func _on_visibility_changed() -> void:
	if visible == true and destroy_timer:
		destroy_timer.start()
