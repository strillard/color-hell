extends BasePowerup

class_name HealingPowerUp

@export var healing : int = 20
@export var damage_multiplier_wrong_color : float = 0.5

func _ready() -> void:
	pass
	
func handle_pickup():
	if player.current_color == color:
		player.heal(healing)
	else:
		player.take_damage(healing * damage_multiplier_wrong_color)
		
	super.handle_pickup()

func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.is_in_group("Player"):
		handle_pickup()
