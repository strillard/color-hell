extends Node

@onready var player: Player = get_tree().get_first_node_in_group("Player")

@export var upgrades: Array[UpgradeEffect] = [] # toutes les upgrades possibles

var current_upgrades: Array[UpgradeEffect] = [] # les upgrades a afficher

var upgrade_buttons: Array[UpgradeButton] = []

func _ready() -> void:
	player.connect("player_level_changed", _on_player_level_changed)
	upgrade_buttons.append(get_child(0))
	upgrade_buttons.append(get_child(1))
	upgrade_buttons.append(get_child(2))

func pick_random_upgrades() -> void:
	if current_upgrades.is_empty():
		current_upgrades.append(pick_random_upgrade())
		current_upgrades.append(pick_random_upgrade())
		current_upgrades.append(pick_random_upgrade())
	else:
		current_upgrades[0] = pick_random_upgrade()
		current_upgrades[1] = pick_random_upgrade()
		current_upgrades[2] = pick_random_upgrade()


func pick_random_upgrade() -> UpgradeEffect:
	var random_pick = upgrades.pick_random()
	while current_upgrades.find(random_pick) != -1: # tant que l'effet est trouvé dans la liste
		random_pick = upgrades.pick_random()
	return random_pick

func _on_any_button_pressed() -> void:
	get_tree().paused = false
	for upgrade_button in upgrade_buttons:
		upgrade_button.hide()
	
func _on_player_level_changed() -> void:
	pick_random_upgrades()
	get_tree().paused = true
	upgrade_buttons[0].grab_focus()

	for i in range(0, upgrade_buttons.size()):
		upgrade_buttons[i].upgrade_effect = current_upgrades[i]
		upgrade_buttons[i].show()
