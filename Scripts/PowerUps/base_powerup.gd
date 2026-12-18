extends StaticBody2D

class_name BasePowerup

signal powerup_picked

@onready var player : CharacterBody2D = get_tree().get_first_node_in_group("Player")
@export var color : GlobalColorPalette.Couleur:
	set(value):
		color = value
		self.modulate = GlobalColorPalette.get_color(color)

func handle_pickup():
	powerup_picked.emit()
	queue_free()
