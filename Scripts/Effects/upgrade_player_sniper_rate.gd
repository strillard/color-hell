extends UpgradeEffect

class_name UpgradeEffectPlayerSniperRate

@export var rate_percentage : float = 20.0

func _init() -> void:
	name = "Sniper Rate"
	description = "Increase sniper shoot rate by 20%"
	icon_path = "res://Assets/Ammo_Sniper.png"

func apply(player : Player = null, bullet : BaseBullet = null):
	var current_percentage = player.shoot_rate_sniper * 100 / player.base_shoot_rate_sniper
	var total_percentage = current_percentage + rate_percentage
	player.shoot_rate_sniper = player.shoot_rate_sniper / (total_percentage / 100)
