extends UpgradeEffect

class_name UpgradeEffectPlayerPistolRate

@export var rate_percentage : float = 30.0

func _init() -> void:
	name = "Pistol Rate"
	description = "Increase pistol shoot rate by 30%"
	icon_path = "res://Assets/Ammo_Pistol.png"

func apply(player : Player = null, bullet : BaseBullet = null):
	var current_percentage = player.shoot_rate * 100 / player.base_shoot_rate
	var total_percentage = current_percentage + rate_percentage
	player.shoot_rate = player.shoot_rate / (total_percentage / 100)