extends Node

class_name NodePool

@export var node_scene : PackedScene 
var cached_nodes : Array[Node2D]

func create_new() -> Node2D:
	var node : Node
	node = node_scene.instantiate()
	cached_nodes.append(node)
	self.add_child(node)
	return node	
	
func spawn() -> Node2D:
	for node in cached_nodes:
		if node.visible == false:
			node.visible = true
			return node
		
	return create_new()
