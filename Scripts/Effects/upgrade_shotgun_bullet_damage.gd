extends UpgradeEffect

class_name UpgradeEffectShotgunBulletDamage

@export var damage_percentage : float = 30.0

func _init() -> void:
	name = "Shotgun damage"
	description = "Increase shotgun damage by 30%"
	icon_path = "res://Assets/Shotgun.png"

func apply(player : Player = null, bullet : BaseBullet = null):
	player.shotgun_bullet_damage = player.shotgun_bullet_damage + (damage_percentage * player.base_shotgun_bullet_damage) / 100
