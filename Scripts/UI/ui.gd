extends Control

@onready var player : Player = get_tree().get_first_node_in_group("Player")
@onready var score_label = $ScoreLabel
@onready var health_label = $HealthLabel
@onready var health_bar = $HealthBar
@onready var xp_bar = $XpBar
@onready var xp_label = $XpLabel
@onready var level_label = $LevelLabel

func _ready() -> void:
	score_label.label_settings.font_color = GlobalColorPalette.get_color(player.current_color)
	health_bar.value = player.current_health
	_on_player_player_color_changed()
	_on_player_player_xp_changed()
	_on_player_player_level_changed()

func update_score():
	score_label.text = "Score : " + str(player.score)
	
func update_health():
	health_bar.value = player.current_health
	health_label.text = str(player.current_health) + "/" + str(player.max_health) 
	
func update_xp():
	xp_bar.value = player.xp
	xp_bar.max_value = player.get_xp_requirement(player.xp_level)
	xp_label.text = str(player.xp) + "/" + str(player.get_xp_requirement(player.xp_level))
	

func _on_enemie_died() -> void:
	update_score()

func _on_player_player_damaged() -> void:
	update_health()

func _on_player_player_color_changed() -> void:
	if score_label and health_bar and level_label and player:
		level_label.label_settings.font_color = GlobalColorPalette.get_color(player.current_color)
		score_label.label_settings.font_color = GlobalColorPalette.get_color(player.current_color)
		health_label.label_settings.font_color = GlobalColorPalette.get_color(player.current_color)
		health_bar.get("theme_override_styles/fill").bg_color =  GlobalColorPalette.get_color(player.current_color)
		xp_label.label_settings.font_color = GlobalColorPalette.get_color(player.current_color)
		xp_bar.get("theme_override_styles/fill").bg_color =  GlobalColorPalette.get_color(player.current_color)


func _on_player_player_healed() -> void:
	update_health()


func _on_player_player_xp_changed() -> void:
	update_xp()


func _on_player_player_level_changed() -> void:
	level_label.text = "Level : " + str(player.xp_level)
