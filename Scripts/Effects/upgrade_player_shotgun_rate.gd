extends UpgradeEffect

class_name UpgradeEffectPlayerShotgunRate

@export var rate_percentage : float = 20.0

func _init() -> void:
	name = "Shotgun Rate"
	description = "Increase shotgun shoot rate by 20%"
	icon_path = "res://Assets/Ammo_Shotgun.png"

func apply(player : Player = null, bullet : BaseBullet = null):
	var current_percentage = player.shoot_rate_shotgun * 100 / player.base_shoot_rate_shotgun
	var total_percentage = current_percentage + rate_percentage
	player.shoot_rate_shotgun = player.shoot_rate_shotgun / (total_percentage / 100)