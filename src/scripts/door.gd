extends Area2D

@export_file("*.tscn") var target_scene: String
@export var target_spawn: String = "SpawnDefault"

func interact() -> void:
	var game := get_tree().get_first_node_in_group("game")
	if game == null:
		push_warning("No node in group 'game' found.")
		return
	game.change_area(target_scene, target_spawn)
