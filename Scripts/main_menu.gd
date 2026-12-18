extends Node2D

@onready var xp_particles : CPUParticles2D = $XpParticles
@onready var player : Player = get_tree().get_first_node_in_group("Player")

func _ready():
	get_tree().paused = false

func _on_play_button_pressed() -> void:
	get_tree().change_scene_to_file("res://Scenes/tutorial.tscn")


func _on_quit_button_pressed() -> void:
	get_tree().quit()


func _on_player_player_color_changed() -> void:
	pass
	# xp_particles.color = GlobalColorPalette.get_color(player.current_color)
