extends Control

@onready var player : Player = get_tree().get_first_node_in_group("Player")
@onready var title_label = $Title
@onready var play_button = $PlayButton
@onready var quit_button = $QuitButton
@onready var try_label = $TryLabel
@onready var move_label = $Move
@onready var arrow_up = $Move/ArrowUp
@onready var arrow_down = $Move/ArrowDown
@onready var arrow_left = $Move/ArrowLeft
@onready var arrow_right = $Move/ArrowRight
@onready var change_color_label = $ChangeColor
@onready var j_key = $ChangeColor/J
@onready var k_key = $ChangeColor/L
@onready var l_key = $ChangeColor/M
@onready var m_key = $ChangeColor/K


func _ready() -> void:
	_on_player_player_color_changed()
	play_button.grab_focus()

func _on_player_player_color_changed() -> void:
	title_label.label_settings.font_color = GlobalColorPalette.get_color(player.current_color)
	move_label.label_settings.font_color = GlobalColorPalette.get_color(player.current_color)
	change_color_label.label_settings.font_color = GlobalColorPalette.get_color(player.current_color)
	try_label.label_settings.font_color = GlobalColorPalette.get_color(player.current_color)
	play_button.add_theme_color_override("font_color", GlobalColorPalette.get_color(player.current_color))
	quit_button.add_theme_color_override("font_color", GlobalColorPalette.get_color(player.current_color))
	arrow_up.self_modulate = GlobalColorPalette.get_color(player.current_color)
	arrow_down.self_modulate = GlobalColorPalette.get_color(player.current_color)
	arrow_right.self_modulate = GlobalColorPalette.get_color(player.current_color)
	arrow_left.self_modulate = GlobalColorPalette.get_color(player.current_color)
	j_key.self_modulate = GlobalColorPalette.get_color(player.current_color)
	k_key.self_modulate = GlobalColorPalette.get_color(player.current_color)
	l_key.self_modulate = GlobalColorPalette.get_color(player.current_color)
	m_key.self_modulate = GlobalColorPalette.get_color(player.current_color)
