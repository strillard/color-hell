extends BasePowerup

class_name PaintBucketPowerUp

@onready var enemies_pool : NodePool = get_tree().get_first_node_in_group("EnemiesPool")
@export var damage_wrong_color : int = 10

func handle_pickup():
	if player.current_color == color:
		if enemies_pool:
			for enemie : BaseEnemy in enemies_pool.cached_nodes:
				enemie.current_color = color
	else:
		player.take_damage(damage_wrong_color)
		
	super.handle_pickup()

func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.is_in_group("Player"):
		handle_pickup()
