extends UpgradeEffect

class_name UpgradeEffectPlayerSpeed

@export var speed_percentage : float = 10.0

func _init() -> void:
	name = "Movement Speed"
	description = "Increase movement speed by 10%"
	icon_path = "res://Assets/Movement_speed.png"

func apply(player : Player = null, bullet : BaseBullet = null):
	player.current_speed = player.current_speed + (speed_percentage * player.base_speed) / 100
