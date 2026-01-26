# res://scripts/EdgeTransition.gd
extends Area2D

@export_file("*.tscn") var target_scene: String
@export var target_spawn: String = "SpawnDefault"

# Optional knobs
@export var player_group: StringName = &"player"
@export var require_floor: bool = false
@export var cooldown_frames: int = 2

var _cooldown := false

func _ready() -> void:
	print("EdgeTransition ready: ", name)
	body_entered.connect(_on_body_entered)
	print("EdgeTransition ", name, " target_scene=", target_scene, " target_spawn=", target_spawn)

func _on_body_entered(body: Node) -> void:
	print("entered:", body.name, " groups:", body.get_groups())
	if _cooldown:
		return

	if player_group != &"" and not body.is_in_group(player_group):
		return

	if require_floor and body is CharacterBody2D and not body.is_on_floor():
		return

	var game := get_tree().get_first_node_in_group("game")
	if game == null:
		push_warning("No node in group 'game' found.")
		return

	_cooldown = true
	game.change_area(target_scene, target_spawn)

	# Avoid immediate re-trigger if spawn overlaps the exit
	for i in cooldown_frames:
		await get_tree().process_frame
	_cooldown = false
