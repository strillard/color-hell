extends Node2D

@export var color : GlobalColorPalette.Couleur = GlobalColorPalette.Couleur.BLEU

@onready var player: Player = get_tree().get_first_node_in_group("Player")

@onready var enemy: BaseEnemy = get_tree().get_first_node_in_group("Enemy")

@onready var powerups: Array = get_tree().get_nodes_in_group("Powerup")

@onready var powerups_grid : GridContainer = $PowerupsGrid
@onready var powerups_textures : Array = powerups_grid.get_children()
@onready var label_1 : Label = $Label
@onready var label_2 : Label = $Label2
@onready var label_3 : Label = $Label3
@onready var label_4 : Label = $Label4
@onready var panel_1 : Panel = $Panel
@onready var panel_2 : Panel = $Panel2
@onready var panel_3 : Panel = $Panel3
@onready var continue_button : Button = $ContinueButton

func _ready():
	continue_button.grab_focus()
	var new_color = GlobalColorPalette.get_color(color)
	label_1.label_settings.font_color = new_color
	label_2.label_settings.font_color = new_color
	label_3.label_settings.font_color = new_color
	label_4.label_settings.font_color = new_color

	panel_1.self_modulate =  new_color
	panel_2.self_modulate =  new_color
	panel_3.self_modulate =  new_color

	for text in powerups_textures:
		text.self_modulate = new_color    

func _on_change_color_timer_timeout() -> void:
	player.current_color = GlobalColorPalette.next_color(player.current_color)
	enemy.current_color = GlobalColorPalette.next_color(enemy.current_color)

	for powerup in powerups:
		powerup.color = GlobalColorPalette.next_color(powerup.color)

	var next_color = GlobalColorPalette.get_color(GlobalColorPalette.next_color(color))
	label_1.label_settings.font_color = next_color
	label_2.label_settings.font_color = next_color
	label_3.label_settings.font_color = next_color
	label_4.label_settings.font_color = next_color

	panel_1.self_modulate =  next_color
	panel_2.self_modulate =  next_color
	panel_3.self_modulate =  next_color

	for text in powerups_textures:
		text.self_modulate = next_color    

	color = GlobalColorPalette.next_color(color)
		


	


func _on_continue_button_pressed() -> void:
	get_tree().change_scene_to_file("res://Scenes/main.tscn")
