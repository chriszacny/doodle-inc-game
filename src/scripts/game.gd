extends Node

@onready var area_root: Node = $AreaRoot
@onready var player: CharacterBody2D = $Player

var current_area: Node = null

func _ready() -> void:
	# Start wherever you want
	change_area("res://areas/home_base_interior.tscn", "SpawnDefault")

func change_area(area_scene_path: String, spawn_name: String) -> void:
	# Remove old area
	if current_area:
		current_area.queue_free()
		current_area = null

	if area_scene_path.is_empty():
		push_error("change_area: area_scene_path is empty.")
		return

	var packed := load(area_scene_path)
	if packed == null:
		push_error("change_area: Failed to load scene at: %s" % area_scene_path)
		return

	if packed is not PackedScene:
		push_error("change_area: Resource is not a PackedScene: %s (%s)" % [area_scene_path, packed])
		return

	current_area = (packed as PackedScene).instantiate()
	area_root.add_child(current_area)

	var spawn := current_area.get_node_or_null(spawn_name)
	if spawn == null:
		push_warning("Spawn not found: %s in %s" % [spawn_name, area_scene_path])
		return

	player.global_position = spawn.global_position
	print("Loaded area:", current_area.scene_file_path)
	print("Spawned in ", area_scene_path, " at ", player.global_position)
	print("Area children:")
	for c in current_area.get_children():
		print(" - ", c.name, " ", c.get_class(), " pos=", (c as Node2D).global_position if c is Node2D else "n/a")
