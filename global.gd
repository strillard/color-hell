extends Node

func find_closest_ennemy(current_position : Vector2, range : Area2D, exception : Node2D = null):
	var enemies_in_range = range.get_overlapping_bodies()
	for enemy in enemies_in_range:
		if exception and exception == enemy:
			enemies_in_range.erase(enemy)
	if enemies_in_range.is_empty():
		return null

	var collision_shape = range.get_child(0)
	var radius = collision_shape.shape.radius
	
	var closest_enemie : BaseEnemy = enemies_in_range.get(0)
	var closest_enemie_dist = closest_enemie.global_position.distance_to(current_position)
	
	for enemie in enemies_in_range:
		if enemie.global_position.distance_to(current_position) < closest_enemie_dist:
			if closest_enemie.global_position.distance_to(current_position) < radius:
				closest_enemie_dist = closest_enemie.global_position.distance_to(current_position)
				closest_enemie = enemie
			
	if closest_enemie.global_position.distance_to(current_position) > radius:
		return null
	return closest_enemie
