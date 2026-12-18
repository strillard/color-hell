extends Button

class_name UpgradeButton

@onready var player : Player = get_tree().get_first_node_in_group("Player")
@onready var upgrade_description : Label = $UpgradeDescription
@onready var upgrade_name : Label = $UpgradeName
@onready var upgrade_icon : Sprite2D = $UpgradeIcon

var upgrade_effect : UpgradeEffect = null:
    set(value):
        upgrade_effect = value
        upgrade_description.text = upgrade_effect.description
        upgrade_name.text = upgrade_effect.name
        upgrade_icon.texture = load(upgrade_effect.icon_path)


func _ready() -> void:
    hide()

func _on_pressed() -> void:
    if (upgrade_effect):
        upgrade_effect.apply(player)

