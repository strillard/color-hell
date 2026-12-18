extends UpgradeEffect

class_name UpgradeEffectSniperBulletDamage

@export var damage_percentage : float = 10.0

func _init() -> void:
	name = "Sniper damage"
	description = "Increase sniper damage by 10%"
	icon_path = "res://Assets/Sniper.png"

func apply(player : Player = null, bullet : BaseBullet = null):
	player.sniper_bullet_damage = player.sniper_bullet_damage + (damage_percentage * player.base_sniper_bullet_damage) / 100
