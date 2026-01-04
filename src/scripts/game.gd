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

	# Instance new area
	var packed := load(area_scene_path) as PackedScene
	current_area = packed.instantiate()
	area_root.add_child(current_area)

	# Move player to the requested spawn point
	var spawn := current_area.get_node_or_null(spawn_name)
	if spawn == null:
		push_warning("Spawn not found: %s in %s" % [spawn_name, area_scene_path])
		return

	player.global_position = spawn.global_position
