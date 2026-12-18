extends UpgradeEffect

class_name UpgradeEffectSmgBulletDamage

@export var damage_percentage : float = 15.0

func _init() -> void:
	name = "Smg damage"
	description = "Increase smg damage by 15%"
	icon_path = "res://Assets/Smg.png"

func apply(player : Player = null, bullet : BaseBullet = null):
	player.smg_bullet_damage = player.smg_bullet_damage + (damage_percentage * player.base_smg_bullet_damage) / 100
