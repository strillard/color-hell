extends Control

@onready var try_again_button : Button = $TryAgainButton
@onready var main_menu_button: Button = $MainMenuButton
@onready var died_label: Label = $DiedLabel
@onready var health_bar : Control = $"../UI/HealthBar"
@onready var health_label : Control = $"../UI/HealthLabel"
@onready var xp_bar : Control = $"../UI/XpBar"
@onready var xp_label : Control = $"../UI/XpLabel"

@onready var enemies_pool : NodePool = get_tree().get_first_node_in_group("EnemiesPool")
@onready var player: Player = get_tree().get_first_node_in_group("Player")


func _ready():
	hide()
	player.player_death.connect(_on_player_death)

func _on_player_death():
	try_again_button.grab_focus()
	try_again_button.add_theme_color_override("font_color", GlobalColorPalette.get_color(player.current_color))
	main_menu_button.add_theme_color_override("font_color", GlobalColorPalette.get_color(player.current_color))
	died_label.label_settings.font_color = GlobalColorPalette.get_color(player.current_color)
	health_bar.hide()
	health_label.hide()
	xp_bar.hide()
	xp_label.hide()
	show()

func _on_visibility_changed() -> void:
	return


func _on_try_again_button_pressed() -> void:
	if enemies_pool:
		for enemie : BaseEnemy in enemies_pool.cached_nodes:
			enemie.queue_free()
	get_tree().paused = false
	get_tree().reload_current_scene()


func _on_main_menu_button_pressed() -> void:
	if enemies_pool:
		for enemie : BaseEnemy in enemies_pool.cached_nodes:
			enemie.queue_free()
	get_tree().change_scene_to_file("res://Scenes/main_menu.tscn")
