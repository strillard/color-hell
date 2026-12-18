extends NodePool

@export var enemies : Array[EnemySpawnRate]

#prend un ennemie aleatoire en fonction de son taux d'apparition
func pick_random_enemy() -> BaseEnemy:
	var total_rates : float = 0.0
	for enemy in enemies:
		total_rates += enemy.value
		
	var pick = randf() * total_rates
	var current_total_rate : float = 0.0
	
	for enemy in enemies:
		current_total_rate += enemy.value
		
		if pick <= current_total_rate:
			return enemy.enemy_scene.instantiate()
			
	return enemies.pick_random().enemy_scene.instantiate()

func create_new() -> Node2D:
	var node : Node
	if not enemies.is_empty():
		node = pick_random_enemy()
	else:
		node = node_scene.instantiate()
	cached_nodes.append(node)
	get_tree().root.add_child(node)
	return node	
