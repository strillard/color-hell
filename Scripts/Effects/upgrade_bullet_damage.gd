extends UpgradeEffect

class_name UpgradeEffectBulletDamage

@export var damage_percentage : float = 25.0

func _init() -> void:
	name = "Pistol damage"
	description = "Increase pistol damage by 25%"
	icon_path = "res://Assets/Pistol.png"

func apply(player : Player = null, bullet : BaseBullet = null):
	player.bullet_damage = player.bullet_damage + (damage_percentage * player.base_bullet_damage) / 100
