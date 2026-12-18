extends UpgradeEffect

class_name UpgradeEffectPlayerSmgRate

@export var rate_percentage : float = 10.0

func _init() -> void:
	name = "SMG Rate"
	description = "Increase smg shoot rate by 10%"
	icon_path = "res://Assets/Ammo_Smg.png"

func apply(player : Player = null, bullet : BaseBullet = null):
	var current_percentage = player.shoot_rate_smg * 100 / player.base_shoot_rate_smg
	var total_percentage = current_percentage + rate_percentage
	player.shoot_rate_smg = player.shoot_rate_smg / (total_percentage / 100)
