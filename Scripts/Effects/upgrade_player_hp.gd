extends UpgradeEffect

class_name UpgradeEffectPlayerHealth

@export var hp_percentage : float = 15.0 

func _init() -> void:
	name = "Max HP"
	description = "Upgrade max hp by 15%"
	icon_path = "res://Assets/Heart.png"


func apply(player : Player = null, bullet : BaseBullet = null):
	var value_added : float = (hp_percentage * player.base_health) / 100
	player.max_health = player.max_health + value_added
	player.current_health = player.current_health + value_added
	player.player_healed.emit()
