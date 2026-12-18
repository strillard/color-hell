extends UpgradeEffect

class_name UpgradeEffectBulletBounce

func _init() -> void:
	name = "Bullet Bounce"
	description = "Bullets can now bounce to closest ennemy"
	icon_path = "res://Assets/Crosshair.png"

func apply(player : Player = null, bullet : BaseBullet = null):
	player.can_bounce_bullet = true
